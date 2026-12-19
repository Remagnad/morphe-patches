.class public final Ld0/m;
.super Ld0/h;
.source "SourceFile"


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ld0/h;-><init>()V

    return-void
.end method


# virtual methods
.method public final f(Ljava/lang/Object;)Z
    .locals 2

    sget-object p1, Ld0/h;->m:Ljava/lang/Object;

    sget-object v0, Ld0/h;->l:Lg/b;

    const/4 v1, 0x0

    invoke-virtual {v0, p0, v1, p1}, Lg/b;->b(Ld0/h;Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    invoke-static {p0}, Ld0/h;->b(Ld0/h;)V

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method
