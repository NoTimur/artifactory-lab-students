В отчёт: готовый publish.yml. Ответ письменно: чем запуск пайплайна в CI отличается от запуска publish.sh на своём ноутбуке (подумайте про воспроизводимость и «у меня работало»)?

готовый publish.yml:
```
name: publish

on:
  push:
    branches: [main]

jobs:
  build-and-publish:
    runs-on: ubuntu-latest
    steps:
      - uses: actions/checkout@v4

      - name: Подготовить приложение
        run: |
          mkdir myapp
          echo "print('hello from CI')" > myapp/main.py
          echo "${{ github.run_number }}" > myapp/VERSION

      - name: Упаковать артефакт
        # 1. ВПИШИТЕ команду упаковки myapp в myapp-<номер>.tar.gz:
        run: tar -czf myapp-${{ github.run_number }}.tar.gz -C myapp .

      - name: Опубликовать в Artifactory
        run: |
          # 2. ВПИШИТЕ флаг curl для загрузки файла:
          CODE=$(curl -s -o /dev/null -w "%{http_code}" \
            -u "${{ secrets.ART_USER }}:${{ secrets.ART_PASSWORD }}" \
            -T myapp-${{ github.run_number }}.tar.gz \
            "${{ secrets.ART_URL }}/myapp-local/myapp/${{ github.run_number }}/myapp-${{ github.run_number }}.tar.gz")
          # 4. ВПИШИТЕ код успешной загрузки:
          if [ "$CODE" != "201" ]; then
            echo "Публикация не удалась: HTTP $CODE"
            exit 1
          fi
          echo "Опубликовано, код $CODE"

```

Вопрос: чем запуск пайплайна в CI отличается от запуска publish.sh на своём ноутбуке (подумайте про воспроизводимость и «у меня работало»)?

Ответ:

При запуске через CI сборка выполняется автоматически на отдельном сервере при каждом push. 
В отличие от локального запуска, она не зависит от настроек компьютера разработчика. 
Благодаря этому команда может быть уверена, что проект собирается в одинаковых условиях, а ошибки сразу видны в логах.