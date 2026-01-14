FROM eclipse-temurin:8-jre-focal

RUN apt-get update && apt-get install -y \
    libxext6 libxrender1 libxtst6 libxi6 libfreetype6 fonts-dejavu \
    && rm -rf /var/lib/apt/lists/*

WORKDIR /aris

COPY app_data/lib/ /aris/
COPY app_data/config/ /aris/config/

ENV JAVA_OPTS="-Dsun.java2d.opengl=true"
ENV _JAVA_AWT_WM_NONREPARENTING=1
ENV LANG=de_DE.UTF-8

CMD ["java", "-Xmx1g", "-cp", "*:config/", "com.idsscheer.aris.expresslauncher.AExpressLauncher"]
