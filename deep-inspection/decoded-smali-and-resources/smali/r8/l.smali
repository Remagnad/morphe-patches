.class public final Lr8/l;
.super Lkotlin/jvm/internal/k;
.source "SourceFile"

# interfaces
.implements Lum/f;


# instance fields
.field public final synthetic e:Lr8/n;

.field public final synthetic h:Lcom/honeyspace/sdk/HoneyScreen;


# direct methods
.method public constructor <init>(Lr8/n;Lcom/honeyspace/sdk/HoneyScreen;)V
    .locals 0

    iput-object p1, p0, Lr8/l;->e:Lr8/n;

    iput-object p2, p0, Lr8/l;->h:Lcom/honeyspace/sdk/HoneyScreen;

    const/4 p1, 0x3

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/k;-><init>(I)V

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 8

    move-object v1, p1

    check-cast v1, Landroid/content/res/Resources;

    move-object v2, p2

    check-cast v2, Lcom/honeyspace/sdk/HoneyBackground;

    check-cast p3, Ljava/lang/Number;

    invoke-virtual {p3}, Ljava/lang/Number;->floatValue()F

    move-result v3

    const-string p1, "res"

    invoke-static {v1, p1}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string p1, "honeyBackground"

    invoke-static {v2, p1}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object p1, p0, Lr8/l;->e:Lr8/n;

    invoke-virtual {p1}, Lr8/n;->b()Lcom/honeyspace/sdk/BackgroundManager;

    move-result-object v0

    iget-object p0, p0, Lr8/l;->h:Lcom/honeyspace/sdk/HoneyScreen;

    invoke-interface {p0}, Lcom/honeyspace/sdk/HoneyScreen;->getContextHash()I

    move-result v4

    const/4 v5, 0x0

    const/16 v6, 0x10

    const/4 v7, 0x0

    invoke-static/range {v0 .. v7}, Lcom/honeyspace/sdk/BackgroundManager$DefaultImpls;->setProgress$default(Lcom/honeyspace/sdk/BackgroundManager;Landroid/content/res/Resources;Lcom/honeyspace/sdk/HoneyBackground;FIZILjava/lang/Object;)V

    sget-object p0, Lmm/n;->a:Lmm/n;

    return-object p0
.end method
