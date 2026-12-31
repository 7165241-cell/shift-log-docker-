FROM  python:3.12-slim
#The version cited was incorrect; we have added "-slim."
WORKDIR /app
#We moved WORKDIR up because we first need to create a folder in imag
COPY requirements.txt .
#We added `COPY requirements.txt` because it cannot perform the installation if it doesn't have the file.
RUN pip install --no-cache -r requirements.txt 
#We moved the installation step before the copying process
# to avoid re-installing every time by utilizing the cache, and we added a period at the end.
COPY . /app 

#We removed `EXPOSE 8000` because it is optional, and we want to define it in the `CMD` instruction instead.
CMD ["uvicorn","app.main:app" ,"--host" ,"0.0.0.0 ", "--port", "8000"]
#We added parentheses, the `--host 0.0.0.0` flag, and quotation marks,
# and broke it down into components; now, it will direct any address from the computer to it.
