.class public final Lsh/f;
.super Lsh/c;
.source "SourceFile"


# instance fields
.field public final synthetic d:I

.field public final e:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/lang/String;)V
    .locals 1

    const/4 v0, 0x1

    iput v0, p0, Lsh/f;->d:I

    invoke-direct {p0}, Lsh/c;-><init>()V

    iput-object p1, p0, Lsh/f;->e:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final b()I
    .locals 0

    iget p0, p0, Lsh/f;->d:I

    packed-switch p0, :pswitch_data_0

    const/4 p0, 0x4

    return p0

    :pswitch_0
    const/4 p0, 0x5

    return p0

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method

.method public final d()Landroid/os/Bundle;
    .locals 3

    iget v0, p0, Lsh/f;->d:I

    iget-object v1, p0, Lsh/f;->e:Ljava/lang/String;

    const-string v2, "key_new_value"

    packed-switch v0, :pswitch_data_0

    goto :goto_0

    :pswitch_0
    invoke-super {p0}, Lsh/c;->d()Landroid/os/Bundle;

    move-result-object p0

    invoke-virtual {p0, v2, v1}, Landroid/os/BaseBundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    return-object p0

    :goto_0
    invoke-super {p0}, Lsh/c;->d()Landroid/os/Bundle;

    move-result-object p0

    invoke-virtual {p0, v2, v1}, Landroid/os/BaseBundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    return-object p0

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
