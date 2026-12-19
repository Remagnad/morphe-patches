.class public final Lj8/c1;
.super Lkotlin/jvm/internal/k;
.source "SourceFile"

# interfaces
.implements Lum/c;


# instance fields
.field public final synthetic e:I

.field public final synthetic h:Lj8/d1;


# direct methods
.method public synthetic constructor <init>(Lj8/d1;I)V
    .locals 0

    iput p2, p0, Lj8/c1;->e:I

    iput-object p1, p0, Lj8/c1;->h:Lj8/d1;

    const/4 p1, 0x1

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/k;-><init>(I)V

    return-void
.end method


# virtual methods
.method public final a(Ljava/io/FileInputStream;)Ljava/io/InputStream;
    .locals 2

    iget v0, p0, Lj8/c1;->e:I

    iget-object p0, p0, Lj8/c1;->h:Lj8/d1;

    const-string v1, "fis"

    packed-switch v0, :pswitch_data_0

    goto :goto_2

    :pswitch_0
    invoke-static {p1, v1}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-boolean v0, p0, Lj8/d1;->l:Z

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lj8/d1;->t:Ljava/lang/String;

    iget v1, p0, Lj8/d1;->x:I

    iget-object p0, p0, Lj8/d1;->n:Lj8/k;

    invoke-virtual {p0, p1, v0, v1}, Lj8/k;->a(Ljava/io/InputStream;Ljava/lang/String;I)Ljavax/crypto/CipherInputStream;

    move-result-object p1

    :goto_0
    return-object p1

    :pswitch_1
    invoke-static {p1, v1}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-boolean v0, p0, Lj8/d1;->l:Z

    if-eqz v0, :cond_1

    goto :goto_1

    :cond_1
    iget-object v0, p0, Lj8/d1;->t:Ljava/lang/String;

    iget v1, p0, Lj8/d1;->x:I

    iget-object p0, p0, Lj8/d1;->n:Lj8/k;

    invoke-virtual {p0, p1, v0, v1}, Lj8/k;->a(Ljava/io/InputStream;Ljava/lang/String;I)Ljavax/crypto/CipherInputStream;

    move-result-object p1

    :goto_1
    return-object p1

    :goto_2
    invoke-static {p1, v1}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-boolean v0, p0, Lj8/d1;->l:Z

    if-eqz v0, :cond_2

    goto :goto_3

    :cond_2
    iget-object v0, p0, Lj8/d1;->t:Ljava/lang/String;

    iget v1, p0, Lj8/d1;->x:I

    iget-object p0, p0, Lj8/d1;->n:Lj8/k;

    invoke-virtual {p0, p1, v0, v1}, Lj8/k;->a(Ljava/io/InputStream;Ljava/lang/String;I)Ljavax/crypto/CipherInputStream;

    move-result-object p1

    :goto_3
    return-object p1

    nop

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 7

    iget v0, p0, Lj8/c1;->e:I

    packed-switch v0, :pswitch_data_0

    goto/16 :goto_2

    :pswitch_0
    check-cast p1, Ljava/io/FileInputStream;

    invoke-virtual {p0, p1}, Lj8/c1;->a(Ljava/io/FileInputStream;)Ljava/io/InputStream;

    move-result-object p0

    return-object p0

    :pswitch_1
    check-cast p1, Ljava/io/FileInputStream;

    invoke-virtual {p0, p1}, Lj8/c1;->a(Ljava/io/FileInputStream;)Ljava/io/InputStream;

    move-result-object p0

    return-object p0

    :pswitch_2
    check-cast p1, Ljava/io/FileOutputStream;

    const-string v0, "fos"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object p0, p0, Lj8/c1;->h:Lj8/d1;

    iget-boolean v0, p0, Lj8/d1;->l:Z

    if-eqz v0, :cond_0

    goto :goto_1

    :cond_0
    iget-object v0, p0, Lj8/d1;->t:Ljava/lang/String;

    iget v1, p0, Lj8/d1;->x:I

    iget-object p0, p0, Lj8/d1;->n:Lj8/k;

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const-string v2, "sessionKey"

    invoke-static {v0, v2}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v2, "AES/CBC/PKCS5Padding"

    invoke-static {v2}, Ljavax/crypto/Cipher;->getInstance(Ljava/lang/String;)Ljavax/crypto/Cipher;

    move-result-object v2

    invoke-virtual {v2}, Ljavax/crypto/Cipher;->getBlockSize()I

    move-result v3

    new-array v3, v3, [B

    new-instance v4, Ljava/security/SecureRandom;

    invoke-direct {v4}, Ljava/security/SecureRandom;-><init>()V

    invoke-virtual {v4, v3}, Ljava/security/SecureRandom;->nextBytes([B)V

    invoke-virtual {p1, v3}, Ljava/io/OutputStream;->write([B)V

    const/16 v4, 0x10

    new-array v4, v4, [B

    const/4 v5, 0x1

    if-ne v1, v5, :cond_1

    new-instance v6, Ljava/security/SecureRandom;

    invoke-direct {v6}, Ljava/security/SecureRandom;-><init>()V

    invoke-virtual {v6, v4}, Ljava/security/SecureRandom;->nextBytes([B)V

    invoke-virtual {p1, v4}, Ljava/io/OutputStream;->write([B)V

    :cond_1
    :try_start_0
    invoke-static {v0, v1, v4}, Lj8/k;->b(Ljava/lang/String;I[B)Ljavax/crypto/spec/SecretKeySpec;

    move-result-object p0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v4, "encryptStream secretKey Exception : "

    invoke-direct {v1, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->warn(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    const/4 p0, 0x0

    :goto_0
    new-instance v0, Ljavax/crypto/spec/IvParameterSpec;

    invoke-direct {v0, v3}, Ljavax/crypto/spec/IvParameterSpec;-><init>([B)V

    invoke-virtual {v2, v5, p0, v0}, Ljavax/crypto/Cipher;->init(ILjava/security/Key;Ljava/security/spec/AlgorithmParameterSpec;)V

    new-instance p0, Ljavax/crypto/CipherOutputStream;

    invoke-direct {p0, p1, v2}, Ljavax/crypto/CipherOutputStream;-><init>(Ljava/io/OutputStream;Ljavax/crypto/Cipher;)V

    move-object p1, p0

    :goto_1
    return-object p1

    :goto_2
    check-cast p1, Ljava/io/FileInputStream;

    invoke-virtual {p0, p1}, Lj8/c1;->a(Ljava/io/FileInputStream;)Ljava/io/InputStream;

    move-result-object p0

    return-object p0

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
