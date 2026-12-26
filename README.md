# Sausage Store

![image](https://user-images.githubusercontent.com/9394918/121517767-69db8a80-c9f8-11eb-835a-e98ca07fd995.png)

## Результаты работы

[Ссылка на приложение](https://s3182147.2sem.students-projects.ru)

[Пайплайн Terraform](https://cloud-services-engineer.gitlab.students-projects.ru/s3182147/sausage-store/-/pipelines/24796)

[Пайплайн Ansible](https://cloud-services-engineer.gitlab.students-projects.ru/s3182147/sausage-store/-/pipelines/24797)

[Пайплайн k8s](https://cloud-services-engineer.gitlab.students-projects.ru/s3182147/sausage-store/-/pipelines/24801)

[Приложение в Argo CD](https://argocd.infra.students-projects.ru/applications/argocd/sausage-store-s3182147)

[Инстанс vault](http://51.250.79.198:8200)

## Примечания

Контейнеры собираются через kaniko, тк на раннере пользователь не входит в докер группу


## Technologies used

* Frontend – TypeScript, Angular.
* Backend  – Java 16, Spring Boot, Spring Data.
* Database – H2.

## Installation guide
### Backend

Install Java 16 and maven and run:

```bash
cd backend
mvn package
cd target
java -jar sausage-store-0.0.1-SNAPSHOT.jar
```

### Frontend

Install NodeJS and npm on your computer and run:

```bash
cd frontend
npm install
npm run build
npm install -g http-server
sudo http-server ./dist/frontend/ -p 80 --proxy http://localhost:8080
```

Then open your browser and go to [http://localhost](http://localhost)
