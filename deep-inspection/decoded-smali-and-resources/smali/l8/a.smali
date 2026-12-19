.class public final Ll8/a;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/honeyspace/sdk/HoneyActionController;


# instance fields
.field public a:Lum/f;

.field public b:Lum/e;

.field public c:Lum/f;


# direct methods
.method public constructor <init>()V
    .locals 1
    .annotation runtime Ljavax/inject/Inject;
    .end annotation

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    sget-object v0, Lq/b;->h:Lq/b;

    iput-object v0, p0, Ll8/a;->a:Lum/f;

    sget-object v0, Lg1/r;->i:Lg1/r;

    iput-object v0, p0, Ll8/a;->b:Lum/e;

    sget-object v0, Lq/b;->i:Lq/b;

    iput-object v0, p0, Ll8/a;->c:Lum/f;

    return-void
.end method


# virtual methods
.method public final getStartActivity()Lum/f;
    .locals 0

    iget-object p0, p0, Ll8/a;->a:Lum/f;

    return-object p0
.end method

.method public final getStartPairActivity()Lum/f;
    .locals 0

    iget-object p0, p0, Ll8/a;->c:Lum/f;

    return-object p0
.end method

.method public final getStartShellTransition()Lum/e;
    .locals 0

    iget-object p0, p0, Ll8/a;->b:Lum/e;

    return-object p0
.end method

.method public final setStartActivity(Lum/f;)V
    .locals 1

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Ll8/a;->a:Lum/f;

    return-void
.end method

.method public final setStartPairActivity(Lum/f;)V
    .locals 1

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Ll8/a;->c:Lum/f;

    return-void
.end method

.method public final setStartShellTransition(Lum/e;)V
    .locals 1

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Ll8/a;->b:Lum/e;

    return-void
.end method
