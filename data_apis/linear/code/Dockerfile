FROM --platform=linux/amd64 public.ecr.aws/lambda/python:3.12

RUN pip install torch

 
COPY lambda_function.py ${LAMBDA_TASK_ROOT}
