.class public final Lsh/a;
.super Lsh/c;
.source "SourceFile"


# instance fields
.field public final d:Z


# direct methods
.method public constructor <init>(Z)V
    .locals 0

    invoke-direct {p0}, Lsh/c;-><init>()V

    iput-boolean p1, p0, Lsh/a;->d:Z

    return-void
.end method


# virtual methods
.method public final a()Ljava/lang/String;
    .locals 0

    const/4 p0, 0x0

    return-object p0
.end method

.method public final b()I
    .locals 0

    const/4 p0, 0x1

    return p0
.end method

.method public final d()Landroid/os/Bundle;
    .locals 2

    invoke-super {p0}, Lsh/c;->d()Landroid/os/Bundle;

    move-result-object v0

    const-string v1, "key_new_state"

    iget-boolean p0, p0, Lsh/a;->d:Z

    invoke-virtual {v0, v1, p0}, Landroid/os/BaseBundle;->putBoolean(Ljava/lang/String;Z)V

    return-object v0
.end method
