FROM espressif/idf:release-v4.4

WORKDIR /app

ADD . /app

# Apply patches
RUN cd /opt/esp/idf && 
    patch --ignore-whitespace -p1 -i "/app/tools/patches/panic-hook (esp-idf 4).diff" && 
    patch --ignore-whitespace -p1 -i "/app/tools/patches/sdcard-fix (esp-idf 4).diff"

# Build ESP32-S3 DevKit image only
SHELL ["/bin/bash", "-c"]
RUN . /opt/esp/idf/export.sh && 
    python rg_tool.py build-img launcher --target=esp32-s3-devkit
