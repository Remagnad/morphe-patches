.class public abstract Lsh/c;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field public final a:Ljava/lang/String;

.field public final b:Lsh/d;

.field public c:Ljava/lang/String;


# direct methods
.method public static constructor <clinit>()V
    .locals 2

    new-instance v0, Lsh/b;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lsh/b;-><init>(I)V

    new-instance v0, Lsh/b;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Lsh/b;-><init>(I)V

    return-void
.end method

.method public constructor <init>()V
    .locals 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-string v0, ""

    iput-object v0, p0, Lsh/c;->a:Ljava/lang/String;

    new-instance v0, Lsh/d;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lsh/d;-><init>(I)V

    iput-object v0, p0, Lsh/c;->b:Lsh/d;

    return-void
.end method


# virtual methods
.method public a()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lsh/c;->a:Ljava/lang/String;

    return-object p0
.end method

.method public abstract b()I
.end method

.method public final c()Lsh/d;
    .locals 0

    iget-object p0, p0, Lsh/c;->b:Lsh/d;

    return-object p0
.end method

.method public d()Landroid/os/Bundle;
    .locals 3

    new-instance v0, Landroid/os/Bundle;

    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    iget-object v1, p0, Lsh/c;->c:Ljava/lang/String;

    if-nez v1, :cond_0

    invoke-static {}, Ljava/util/UUID;->randomUUID()Ljava/util/UUID;

    move-result-object v1

    invoke-virtual {v1}, Ljava/util/UUID;->toString()Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lsh/c;->c:Ljava/lang/String;

    :cond_0
    iget-object v1, p0, Lsh/c;->c:Ljava/lang/String;

    const-string v2, "key_action_id"

    invoke-virtual {v0, v2, v1}, Landroid/os/BaseBundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    const-string v1, "key_action_type"

    invoke-virtual {p0}, Lsh/c;->b()I

    move-result v2

    invoke-virtual {v0, v1, v2}, Landroid/os/BaseBundle;->putInt(Ljava/lang/String;I)V

    const-string v1, "key_template_id"

    invoke-virtual {p0}, Lsh/c;->a()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Landroid/os/BaseBundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    iget-object p0, p0, Lsh/c;->b:Lsh/d;

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v1, Landroid/os/Bundle;

    invoke-direct {v1}, Landroid/os/Bundle;-><init>()V

    iget-boolean p0, p0, Lsh/d;->b:Z

    const-string v2, "dex_mode"

    invoke-virtual {v1, v2, p0}, Landroid/os/BaseBundle;->putBoolean(Ljava/lang/String;Z)V

    const-string p0, "command_param"

    invoke-virtual {v0, p0, v1}, Landroid/os/Bundle;->putBundle(Ljava/lang/String;Landroid/os/Bundle;)V

    return-object v0
.end method
