.class public abstract Lcom/samsung/app/honeyspace/edge/backup/e;
.super Ljava/lang/Object;
.source "SourceFile"


# static fields
.field public static a:Ljavax/crypto/Cipher;

.field public static b:Ljavax/crypto/spec/SecretKeySpec;

.field public static c:[B

.field public static d:Ljava/lang/String;

.field public static final e:Ljava/security/SecureRandom;


# direct methods
.method public static constructor <clinit>()V
    .locals 1

    new-instance v0, Ljava/security/SecureRandom;

    invoke-direct {v0}, Ljava/security/SecureRandom;-><init>()V

    sput-object v0, Lcom/samsung/app/honeyspace/edge/backup/e;->e:Ljava/security/SecureRandom;

    return-void
.end method

.method public static varargs a([Ljava/io/Closeable;)V
    .locals 4

    array-length v0, p0

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_1

    aget-object v2, p0, v1

    if-nez v2, :cond_0

    goto :goto_1

    :cond_0
    :try_start_0
    invoke-interface {v2}, Ljava/io/Closeable;->close()V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    move-exception v2

    const-string v3, "Edge.Encryption"

    invoke-virtual {v2}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v2

    invoke-static {v3, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :goto_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    return-void
.end method

.method public static b(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/io/File;
    .locals 12

    const-string v0, "fail to make new decryptfile "

    const-string v1, "Edge.Encryption"

    new-instance v2, Ljava/io/File;

    const-string v3, "/"

    invoke-static {p1, v3, p3}, Lcom/honeyspace/ui/common/parser/a;->k(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-direct {v2, v4}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    new-instance v4, Ljava/io/File;

    invoke-static {p1, v3, p2}, Lcom/honeyspace/ui/common/parser/a;->k(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {v4, p1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    const/4 p1, 0x2

    const/4 p2, 0x1

    const/4 v3, 0x3

    const/4 v5, 0x0

    const/4 v6, 0x0

    :try_start_0
    invoke-virtual {v4}, Ljava/io/File;->exists()Z

    move-result v7
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_3
    .catch Ljava/security/NoSuchAlgorithmException; {:try_start_0 .. :try_end_0} :catch_3
    .catch Ljava/security/spec/InvalidKeySpecException; {:try_start_0 .. :try_end_0} :catch_3
    .catch Ljava/security/InvalidAlgorithmParameterException; {:try_start_0 .. :try_end_0} :catch_3
    .catch Ljava/security/InvalidKeyException; {:try_start_0 .. :try_end_0} :catch_3
    .catchall {:try_start_0 .. :try_end_0} :catchall_3

    if-nez v7, :cond_0

    new-array p0, v3, [Ljava/io/Closeable;

    aput-object v6, p0, v5

    aput-object v6, p0, p2

    aput-object v6, p0, p1

    invoke-static {p0}, Lcom/samsung/app/honeyspace/edge/backup/e;->a([Ljava/io/Closeable;)V

    return-object v6

    :cond_0
    :try_start_1
    invoke-virtual {v2}, Ljava/io/File;->exists()Z

    move-result v7

    if-nez v7, :cond_1

    invoke-virtual {v2}, Ljava/io/File;->createNewFile()Z

    move-result v7

    if-nez v7, :cond_1

    invoke-virtual {v0, p3}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-static {v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_3
    .catch Ljava/security/NoSuchAlgorithmException; {:try_start_1 .. :try_end_1} :catch_3
    .catch Ljava/security/spec/InvalidKeySpecException; {:try_start_1 .. :try_end_1} :catch_3
    .catch Ljava/security/InvalidAlgorithmParameterException; {:try_start_1 .. :try_end_1} :catch_3
    .catch Ljava/security/InvalidKeyException; {:try_start_1 .. :try_end_1} :catch_3
    .catchall {:try_start_1 .. :try_end_1} :catchall_3

    new-array p0, v3, [Ljava/io/Closeable;

    aput-object v6, p0, v5

    aput-object v6, p0, p2

    aput-object v6, p0, p1

    invoke-static {p0}, Lcom/samsung/app/honeyspace/edge/backup/e;->a([Ljava/io/Closeable;)V

    return-object v6

    :cond_1
    :try_start_2
    invoke-virtual {v4}, Ljava/io/File;->length()J

    move-result-wide v7

    const-wide/16 v9, 0x0

    cmp-long p3, v7, v9

    if-lez p3, :cond_4

    new-instance p3, Ljava/io/FileInputStream;

    invoke-direct {p3, v4}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V
    :try_end_2
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_3
    .catch Ljava/security/NoSuchAlgorithmException; {:try_start_2 .. :try_end_2} :catch_3
    .catch Ljava/security/spec/InvalidKeySpecException; {:try_start_2 .. :try_end_2} :catch_3
    .catch Ljava/security/InvalidAlgorithmParameterException; {:try_start_2 .. :try_end_2} :catch_3
    .catch Ljava/security/InvalidKeyException; {:try_start_2 .. :try_end_2} :catch_3
    .catchall {:try_start_2 .. :try_end_2} :catchall_3

    :try_start_3
    invoke-static {p3, p0}, Lcom/samsung/app/honeyspace/edge/backup/e;->c(Ljava/io/FileInputStream;I)Ljavax/crypto/CipherInputStream;

    move-result-object p0
    :try_end_3
    .catch Ljava/io/IOException; {:try_start_3 .. :try_end_3} :catch_2
    .catch Ljava/security/NoSuchAlgorithmException; {:try_start_3 .. :try_end_3} :catch_2
    .catch Ljava/security/spec/InvalidKeySpecException; {:try_start_3 .. :try_end_3} :catch_2
    .catch Ljava/security/InvalidAlgorithmParameterException; {:try_start_3 .. :try_end_3} :catch_2
    .catch Ljava/security/InvalidKeyException; {:try_start_3 .. :try_end_3} :catch_2
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    if-nez p0, :cond_2

    new-array v0, v3, [Ljava/io/Closeable;

    aput-object p0, v0, v5

    aput-object v6, v0, p2

    aput-object p3, v0, p1

    invoke-static {v0}, Lcom/samsung/app/honeyspace/edge/backup/e;->a([Ljava/io/Closeable;)V

    return-object v6

    :cond_2
    :try_start_4
    new-instance v0, Ljava/io/FileOutputStream;

    invoke-direct {v0, v2}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    :try_end_4
    .catch Ljava/io/IOException; {:try_start_4 .. :try_end_4} :catch_1
    .catch Ljava/security/NoSuchAlgorithmException; {:try_start_4 .. :try_end_4} :catch_1
    .catch Ljava/security/spec/InvalidKeySpecException; {:try_start_4 .. :try_end_4} :catch_1
    .catch Ljava/security/InvalidAlgorithmParameterException; {:try_start_4 .. :try_end_4} :catch_1
    .catch Ljava/security/InvalidKeyException; {:try_start_4 .. :try_end_4} :catch_1
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    const/16 v4, 0x400

    :try_start_5
    new-array v6, v4, [B

    :goto_0
    invoke-virtual {p0, v6, v5, v4}, Ljava/io/InputStream;->read([BII)I

    move-result v7

    const/4 v8, -0x1

    if-eq v7, v8, :cond_3

    invoke-virtual {v0, v6, v5, v7}, Ljava/io/OutputStream;->write([BII)V
    :try_end_5
    .catch Ljava/io/IOException; {:try_start_5 .. :try_end_5} :catch_0
    .catch Ljava/security/NoSuchAlgorithmException; {:try_start_5 .. :try_end_5} :catch_0
    .catch Ljava/security/spec/InvalidKeySpecException; {:try_start_5 .. :try_end_5} :catch_0
    .catch Ljava/security/InvalidAlgorithmParameterException; {:try_start_5 .. :try_end_5} :catch_0
    .catch Ljava/security/InvalidKeyException; {:try_start_5 .. :try_end_5} :catch_0
    .catchall {:try_start_5 .. :try_end_5} :catchall_0

    goto :goto_0

    :cond_3
    move-object v6, p0

    goto :goto_3

    :catchall_0
    move-exception v1

    move-object v6, v0

    goto :goto_1

    :catch_0
    move-exception v4

    move-object v6, v0

    goto :goto_2

    :catchall_1
    move-exception v0

    move-object v1, v0

    :goto_1
    move-object v11, v6

    move-object v6, p0

    move-object p0, v11

    goto :goto_6

    :catch_1
    move-exception v0

    move-object v4, v0

    :goto_2
    move-object v11, v6

    move-object v6, p0

    move-object p0, v11

    goto :goto_4

    :catchall_2
    move-exception v1

    move-object p0, v6

    goto :goto_6

    :catch_2
    move-exception p0

    move-object v4, p0

    move-object p0, v6

    goto :goto_4

    :cond_4
    move-object p3, v6

    move-object v0, p3

    :goto_3
    new-array p0, v3, [Ljava/io/Closeable;

    aput-object v6, p0, v5

    aput-object v0, p0, p2

    aput-object p3, p0, p1

    invoke-static {p0}, Lcom/samsung/app/honeyspace/edge/backup/e;->a([Ljava/io/Closeable;)V

    goto :goto_5

    :catchall_3
    move-exception p0

    move-object v1, p0

    move-object p0, v6

    move-object p3, p0

    goto :goto_6

    :catch_3
    move-exception p0

    move-object v4, p0

    move-object p0, v6

    move-object p3, p0

    :goto_4
    :try_start_6
    invoke-virtual {v4}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_4

    new-array v0, v3, [Ljava/io/Closeable;

    aput-object v6, v0, v5

    aput-object p0, v0, p2

    aput-object p3, v0, p1

    invoke-static {v0}, Lcom/samsung/app/honeyspace/edge/backup/e;->a([Ljava/io/Closeable;)V

    :goto_5
    return-object v2

    :catchall_4
    move-exception v0

    move-object v1, v0

    :goto_6
    new-array v0, v3, [Ljava/io/Closeable;

    aput-object v6, v0, v5

    aput-object p0, v0, p2

    aput-object p3, v0, p1

    invoke-static {v0}, Lcom/samsung/app/honeyspace/edge/backup/e;->a([Ljava/io/Closeable;)V

    throw v1
.end method

.method public static c(Ljava/io/FileInputStream;I)Ljavax/crypto/CipherInputStream;
    .locals 3

    sget-object v0, Lcom/samsung/app/honeyspace/edge/backup/e;->a:Ljavax/crypto/Cipher;

    invoke-virtual {v0}, Ljavax/crypto/Cipher;->getBlockSize()I

    move-result v0

    new-array v0, v0, [B

    invoke-virtual {p0, v0}, Ljava/io/InputStream;->read([B)I

    move-result v1

    const/4 v2, 0x0

    if-gez v1, :cond_0

    return-object v2

    :cond_0
    new-instance v1, Ljavax/crypto/spec/IvParameterSpec;

    invoke-direct {v1, v0}, Ljavax/crypto/spec/IvParameterSpec;-><init>([B)V

    const/4 v0, 0x1

    if-ne p1, v0, :cond_2

    const/16 p1, 0x10

    new-array p1, p1, [B

    sput-object p1, Lcom/samsung/app/honeyspace/edge/backup/e;->c:[B

    invoke-virtual {p0, p1}, Ljava/io/InputStream;->read([B)I

    move-result p1

    if-gez p1, :cond_1

    return-object v2

    :cond_1
    invoke-static {}, Lcom/samsung/app/honeyspace/edge/backup/e;->f()Ljavax/crypto/spec/SecretKeySpec;

    move-result-object p1

    sput-object p1, Lcom/samsung/app/honeyspace/edge/backup/e;->b:Ljavax/crypto/spec/SecretKeySpec;

    goto :goto_0

    :cond_2
    invoke-static {}, Lcom/samsung/app/honeyspace/edge/backup/e;->g()Ljavax/crypto/spec/SecretKeySpec;

    move-result-object p1

    sput-object p1, Lcom/samsung/app/honeyspace/edge/backup/e;->b:Ljavax/crypto/spec/SecretKeySpec;

    :goto_0
    sget-object p1, Lcom/samsung/app/honeyspace/edge/backup/e;->a:Ljavax/crypto/Cipher;

    sget-object v0, Lcom/samsung/app/honeyspace/edge/backup/e;->b:Ljavax/crypto/spec/SecretKeySpec;

    const/4 v2, 0x2

    invoke-virtual {p1, v2, v0, v1}, Ljavax/crypto/Cipher;->init(ILjava/security/Key;Ljava/security/spec/AlgorithmParameterSpec;)V

    new-instance p1, Ljavax/crypto/CipherInputStream;

    sget-object v0, Lcom/samsung/app/honeyspace/edge/backup/e;->a:Ljavax/crypto/Cipher;

    invoke-direct {p1, p0, v0}, Ljavax/crypto/CipherInputStream;-><init>(Ljava/io/InputStream;Ljavax/crypto/Cipher;)V

    return-object p1
.end method

.method public static d(Ljava/io/File;Ljava/lang/String;I)Ljava/io/File;
    .locals 13

    const-string v0, "Edge.Encryption"

    const-string v1, "fail to make new encryptedfile "

    new-instance v2, Ljava/io/File;

    invoke-direct {v2, p1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    const/4 v3, 0x2

    const/4 v4, 0x1

    const/4 v5, 0x3

    const/4 v6, 0x0

    const/4 v7, 0x0

    :try_start_0
    invoke-virtual {v2}, Ljava/io/File;->exists()Z

    move-result v8

    if-nez v8, :cond_0

    invoke-virtual {v2}, Ljava/io/File;->createNewFile()Z

    move-result v8

    if-nez v8, :cond_0

    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_2
    .catch Ljava/security/NoSuchAlgorithmException; {:try_start_0 .. :try_end_0} :catch_2
    .catch Ljava/security/spec/InvalidKeySpecException; {:try_start_0 .. :try_end_0} :catch_2
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_2
    .catch Ljava/security/InvalidAlgorithmParameterException; {:try_start_0 .. :try_end_0} :catch_2
    .catch Ljava/security/InvalidKeyException; {:try_start_0 .. :try_end_0} :catch_2
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    new-array p0, v5, [Ljava/io/Closeable;

    aput-object v7, p0, v6

    aput-object v7, p0, v4

    aput-object v7, p0, v3

    invoke-static {p0}, Lcom/samsung/app/honeyspace/edge/backup/e;->a([Ljava/io/Closeable;)V

    return-object v7

    :cond_0
    :try_start_1
    invoke-virtual {p0}, Ljava/io/File;->length()J

    move-result-wide v8

    const-wide/16 v10, 0x0

    cmp-long p1, v8, v10

    if-lez p1, :cond_2

    new-instance p1, Ljava/io/FileInputStream;

    invoke-direct {p1, p0}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_2
    .catch Ljava/security/NoSuchAlgorithmException; {:try_start_1 .. :try_end_1} :catch_2
    .catch Ljava/security/spec/InvalidKeySpecException; {:try_start_1 .. :try_end_1} :catch_2
    .catch Ljava/lang/RuntimeException; {:try_start_1 .. :try_end_1} :catch_2
    .catch Ljava/security/InvalidAlgorithmParameterException; {:try_start_1 .. :try_end_1} :catch_2
    .catch Ljava/security/InvalidKeyException; {:try_start_1 .. :try_end_1} :catch_2
    .catchall {:try_start_1 .. :try_end_1} :catchall_2

    :try_start_2
    new-instance p0, Ljava/io/FileOutputStream;

    invoke-direct {p0, v2}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    :try_end_2
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_1
    .catch Ljava/security/NoSuchAlgorithmException; {:try_start_2 .. :try_end_2} :catch_1
    .catch Ljava/security/spec/InvalidKeySpecException; {:try_start_2 .. :try_end_2} :catch_1
    .catch Ljava/lang/RuntimeException; {:try_start_2 .. :try_end_2} :catch_1
    .catch Ljava/security/InvalidAlgorithmParameterException; {:try_start_2 .. :try_end_2} :catch_1
    .catch Ljava/security/InvalidKeyException; {:try_start_2 .. :try_end_2} :catch_1
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    :try_start_3
    invoke-static {p0, p2}, Lcom/samsung/app/honeyspace/edge/backup/e;->e(Ljava/io/FileOutputStream;I)Ljavax/crypto/CipherOutputStream;

    move-result-object v7

    const/16 p2, 0x400

    new-array v1, p2, [B

    :goto_0
    invoke-virtual {p1, v1, v6, p2}, Ljava/io/InputStream;->read([BII)I

    move-result v8

    const/4 v9, -0x1

    if-eq v8, v9, :cond_1

    invoke-virtual {v7, v1, v6, v8}, Ljava/io/OutputStream;->write([BII)V
    :try_end_3
    .catch Ljava/io/IOException; {:try_start_3 .. :try_end_3} :catch_0
    .catch Ljava/security/NoSuchAlgorithmException; {:try_start_3 .. :try_end_3} :catch_0
    .catch Ljava/security/spec/InvalidKeySpecException; {:try_start_3 .. :try_end_3} :catch_0
    .catch Ljava/lang/RuntimeException; {:try_start_3 .. :try_end_3} :catch_0
    .catch Ljava/security/InvalidAlgorithmParameterException; {:try_start_3 .. :try_end_3} :catch_0
    .catch Ljava/security/InvalidKeyException; {:try_start_3 .. :try_end_3} :catch_0
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    goto :goto_0

    :cond_1
    move-object v12, p1

    move-object p1, p0

    move-object p0, v7

    move-object v7, v12

    goto :goto_3

    :catchall_0
    move-exception p2

    goto :goto_1

    :catch_0
    move-exception p2

    goto :goto_2

    :goto_1
    move-object v12, p1

    move-object p1, p0

    move-object p0, v7

    move-object v7, v12

    goto :goto_8

    :goto_2
    move-object v12, p1

    move-object p1, p0

    move-object p0, v7

    move-object v7, v12

    goto :goto_6

    :catchall_1
    move-exception p0

    move-object p2, p0

    move-object p0, v7

    move-object v7, p1

    goto :goto_4

    :catch_1
    move-exception p0

    move-object p2, p0

    move-object p0, v7

    move-object v7, p1

    goto :goto_5

    :cond_2
    move-object p0, v7

    move-object p1, p0

    :goto_3
    new-array p2, v5, [Ljava/io/Closeable;

    aput-object v7, p2, v6

    aput-object p0, p2, v4

    aput-object p1, p2, v3

    invoke-static {p2}, Lcom/samsung/app/honeyspace/edge/backup/e;->a([Ljava/io/Closeable;)V

    goto :goto_7

    :catchall_2
    move-exception p0

    move-object p2, p0

    move-object p0, v7

    :goto_4
    move-object p1, p0

    goto :goto_8

    :catch_2
    move-exception p0

    move-object p2, p0

    move-object p0, v7

    :goto_5
    move-object p1, p0

    :goto_6
    :try_start_4
    invoke-virtual {p2}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object p2

    invoke-static {v0, p2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_3

    new-array p2, v5, [Ljava/io/Closeable;

    aput-object v7, p2, v6

    aput-object p0, p2, v4

    aput-object p1, p2, v3

    invoke-static {p2}, Lcom/samsung/app/honeyspace/edge/backup/e;->a([Ljava/io/Closeable;)V

    :goto_7
    return-object v2

    :catchall_3
    move-exception p2

    :goto_8
    new-array v0, v5, [Ljava/io/Closeable;

    aput-object v7, v0, v6

    aput-object p0, v0, v4

    aput-object p1, v0, v3

    invoke-static {v0}, Lcom/samsung/app/honeyspace/edge/backup/e;->a([Ljava/io/Closeable;)V

    throw p2
.end method

.method public static e(Ljava/io/FileOutputStream;I)Ljavax/crypto/CipherOutputStream;
    .locals 3

    sget-object v0, Lcom/samsung/app/honeyspace/edge/backup/e;->a:Ljavax/crypto/Cipher;

    invoke-virtual {v0}, Ljavax/crypto/Cipher;->getBlockSize()I

    move-result v0

    new-array v0, v0, [B

    sget-object v1, Lcom/samsung/app/honeyspace/edge/backup/e;->e:Ljava/security/SecureRandom;

    invoke-virtual {v1, v0}, Ljava/security/SecureRandom;->nextBytes([B)V

    new-instance v2, Ljavax/crypto/spec/IvParameterSpec;

    invoke-direct {v2, v0}, Ljavax/crypto/spec/IvParameterSpec;-><init>([B)V

    invoke-virtual {p0, v0}, Ljava/io/OutputStream;->write([B)V

    const/4 v0, 0x1

    if-ne p1, v0, :cond_0

    const/16 p1, 0x10

    new-array p1, p1, [B

    invoke-virtual {v1, p1}, Ljava/security/SecureRandom;->nextBytes([B)V

    sput-object p1, Lcom/samsung/app/honeyspace/edge/backup/e;->c:[B

    invoke-virtual {p0, p1}, Ljava/io/OutputStream;->write([B)V

    invoke-static {}, Lcom/samsung/app/honeyspace/edge/backup/e;->f()Ljavax/crypto/spec/SecretKeySpec;

    move-result-object p1

    sput-object p1, Lcom/samsung/app/honeyspace/edge/backup/e;->b:Ljavax/crypto/spec/SecretKeySpec;

    goto :goto_0

    :cond_0
    invoke-static {}, Lcom/samsung/app/honeyspace/edge/backup/e;->g()Ljavax/crypto/spec/SecretKeySpec;

    move-result-object p1

    sput-object p1, Lcom/samsung/app/honeyspace/edge/backup/e;->b:Ljavax/crypto/spec/SecretKeySpec;

    :goto_0
    sget-object p1, Lcom/samsung/app/honeyspace/edge/backup/e;->a:Ljavax/crypto/Cipher;

    sget-object v1, Lcom/samsung/app/honeyspace/edge/backup/e;->b:Ljavax/crypto/spec/SecretKeySpec;

    invoke-virtual {p1, v0, v1, v2}, Ljavax/crypto/Cipher;->init(ILjava/security/Key;Ljava/security/spec/AlgorithmParameterSpec;)V

    new-instance p1, Ljavax/crypto/CipherOutputStream;

    sget-object v0, Lcom/samsung/app/honeyspace/edge/backup/e;->a:Ljavax/crypto/Cipher;

    invoke-direct {p1, p0, v0}, Ljavax/crypto/CipherOutputStream;-><init>(Ljava/io/OutputStream;Ljavax/crypto/Cipher;)V

    return-object p1
.end method

.method public static f()Ljavax/crypto/spec/SecretKeySpec;
    .locals 6

    sget-object v0, Lcom/samsung/app/honeyspace/edge/backup/e;->d:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->toCharArray()[C

    move-result-object v0

    const-string v1, "PBKDF2WithHmacSHA1"

    invoke-static {v1}, Ljavax/crypto/SecretKeyFactory;->getInstance(Ljava/lang/String;)Ljavax/crypto/SecretKeyFactory;

    move-result-object v1

    new-instance v2, Ljavax/crypto/spec/PBEKeySpec;

    sget-object v3, Lcom/samsung/app/honeyspace/edge/backup/e;->c:[B

    const/16 v4, 0x3e8

    const/16 v5, 0x100

    invoke-direct {v2, v0, v3, v4, v5}, Ljavax/crypto/spec/PBEKeySpec;-><init>([C[BII)V

    invoke-virtual {v1, v2}, Ljavax/crypto/SecretKeyFactory;->generateSecret(Ljava/security/spec/KeySpec;)Ljavax/crypto/SecretKey;

    move-result-object v0

    new-instance v1, Ljavax/crypto/spec/SecretKeySpec;

    invoke-interface {v0}, Ljava/security/Key;->getEncoded()[B

    move-result-object v0

    const-string v2, "AES"

    invoke-direct {v1, v0, v2}, Ljavax/crypto/spec/SecretKeySpec;-><init>([BLjava/lang/String;)V

    return-object v1
.end method

.method public static g()Ljavax/crypto/spec/SecretKeySpec;
    .locals 4

    const-string v0, "SHA-256"

    invoke-static {v0}, Ljava/security/MessageDigest;->getInstance(Ljava/lang/String;)Ljava/security/MessageDigest;

    move-result-object v0

    sget-object v1, Lcom/samsung/app/honeyspace/edge/backup/e;->d:Ljava/lang/String;

    sget-object v2, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {v1, v2}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/security/MessageDigest;->update([B)V

    const/16 v1, 0x10

    new-array v2, v1, [B

    invoke-virtual {v0}, Ljava/security/MessageDigest;->digest()[B

    move-result-object v0

    const/4 v3, 0x0

    invoke-static {v0, v3, v2, v3, v1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    new-instance v0, Ljavax/crypto/spec/SecretKeySpec;

    const-string v1, "AES"

    invoke-direct {v0, v2, v1}, Ljavax/crypto/spec/SecretKeySpec;-><init>([BLjava/lang/String;)V

    return-object v0
.end method

.method public static h(Ljava/lang/String;)V
    .locals 3

    sput-object p0, Lcom/samsung/app/honeyspace/edge/backup/e;->d:Ljava/lang/String;

    const-string p0, "SHA-256"

    invoke-static {p0}, Ljava/security/MessageDigest;->getInstance(Ljava/lang/String;)Ljava/security/MessageDigest;

    move-result-object p0

    sget-object v0, Lcom/samsung/app/honeyspace/edge/backup/e;->d:Ljava/lang/String;

    sget-object v1, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {v0, v1}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v0

    invoke-virtual {p0, v0}, Ljava/security/MessageDigest;->update([B)V

    const/16 v0, 0x10

    new-array v1, v0, [B

    invoke-virtual {p0}, Ljava/security/MessageDigest;->digest()[B

    move-result-object p0

    const/4 v2, 0x0

    invoke-static {p0, v2, v1, v2, v0}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    const-string p0, "AES/CBC/PKCS5Padding"

    invoke-static {p0}, Ljavax/crypto/Cipher;->getInstance(Ljava/lang/String;)Ljavax/crypto/Cipher;

    move-result-object p0

    sput-object p0, Lcom/samsung/app/honeyspace/edge/backup/e;->a:Ljavax/crypto/Cipher;

    new-instance p0, Ljavax/crypto/spec/SecretKeySpec;

    const-string v0, "AES"

    invoke-direct {p0, v1, v0}, Ljavax/crypto/spec/SecretKeySpec;-><init>([BLjava/lang/String;)V

    sput-object p0, Lcom/samsung/app/honeyspace/edge/backup/e;->b:Ljavax/crypto/spec/SecretKeySpec;

    return-void
.end method
