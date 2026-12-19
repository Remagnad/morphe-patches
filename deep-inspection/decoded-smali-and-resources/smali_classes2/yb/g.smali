.class public final Lyb/g;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field public final a:Landroid/content/Context;

.field public final b:Lmm/j;

.field public final c:Lyb/f;


# direct methods
.method public constructor <init>(Landroid/content/Context;Lcom/honeyspace/common/utils/CoverSyncHelper;IZLcom/honeyspace/ui/common/util/TaskbarUtil;)V
    .locals 2

    const-string v0, "context"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "coverSyncHelper"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "deviceType"

    invoke-static {p3, v0}, Lcom/honeyspace/ui/common/parser/a;->u(ILjava/lang/String;)V

    const-string v0, "taskbarUtil"

    invoke-static {p5, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lyb/g;->a:Landroid/content/Context;

    new-instance v0, Lr9/b;

    const/16 v1, 0x1a

    invoke-direct {v0, v1, p0}, Lr9/b;-><init>(ILjava/lang/Object;)V

    invoke-static {v0}, Lgi/k;->G(Lum/a;)Lmm/j;

    move-result-object v0

    iput-object v0, p0, Lyb/g;->b:Lmm/j;

    const/4 v0, 0x2

    if-ne p3, v0, :cond_1

    if-eqz p4, :cond_0

    new-instance p2, Lyb/h;

    invoke-virtual {p0}, Lyb/g;->a()Lcom/honeyspace/common/ui/window/WindowBounds;

    move-result-object p3

    invoke-direct {p2, p1, p3, p5}, Lyb/h;-><init>(Landroid/content/Context;Lcom/honeyspace/common/ui/window/WindowBounds;Lcom/honeyspace/ui/common/util/TaskbarUtil;)V

    goto :goto_0

    :cond_0
    new-instance p2, Lyb/k;

    invoke-virtual {p0}, Lyb/g;->a()Lcom/honeyspace/common/ui/window/WindowBounds;

    move-result-object p3

    invoke-direct {p2, p1, p3}, Lyb/k;-><init>(Landroid/content/Context;Lcom/honeyspace/common/ui/window/WindowBounds;)V

    goto :goto_0

    :cond_1
    const/4 p4, 0x3

    if-ne p3, p4, :cond_4

    invoke-virtual {p2}, Lcom/honeyspace/common/utils/CoverSyncHelper;->isCoverMainSyncEnabled()Z

    move-result p2

    if-eqz p2, :cond_2

    invoke-static {p1}, Lcom/honeyspace/common/utils/ContextExtensionKt;->isMainDisplay(Landroid/content/Context;)Z

    move-result p2

    if-eqz p2, :cond_2

    new-instance p2, Lyb/e;

    invoke-virtual {p0}, Lyb/g;->a()Lcom/honeyspace/common/ui/window/WindowBounds;

    move-result-object p3

    invoke-direct {p2, p1, p3}, Lyb/e;-><init>(Landroid/content/Context;Lcom/honeyspace/common/ui/window/WindowBounds;)V

    goto :goto_0

    :cond_2
    invoke-static {p1}, Lcom/honeyspace/common/utils/ContextExtensionKt;->isMainDisplay(Landroid/content/Context;)Z

    move-result p2

    if-eqz p2, :cond_3

    new-instance p2, Lyb/d;

    invoke-virtual {p0}, Lyb/g;->a()Lcom/honeyspace/common/ui/window/WindowBounds;

    move-result-object p3

    invoke-direct {p2, p1, p3}, Lyb/d;-><init>(Landroid/content/Context;Lcom/honeyspace/common/ui/window/WindowBounds;)V

    goto :goto_0

    :cond_3
    new-instance p2, Lyb/b;

    invoke-virtual {p0}, Lyb/g;->a()Lcom/honeyspace/common/ui/window/WindowBounds;

    move-result-object p3

    invoke-direct {p2, p1, p3}, Lyb/b;-><init>(Landroid/content/Context;Lcom/honeyspace/common/ui/window/WindowBounds;)V

    goto :goto_0

    :cond_4
    new-instance p2, Lyb/j;

    invoke-virtual {p0}, Lyb/g;->a()Lcom/honeyspace/common/ui/window/WindowBounds;

    move-result-object p3

    invoke-direct {p2, p1, p3}, Lyb/j;-><init>(Landroid/content/Context;Lcom/honeyspace/common/ui/window/WindowBounds;)V

    :goto_0
    iput-object p2, p0, Lyb/g;->c:Lyb/f;

    return-void
.end method


# virtual methods
.method public final a()Lcom/honeyspace/common/ui/window/WindowBounds;
    .locals 0

    iget-object p0, p0, Lyb/g;->b:Lmm/j;

    invoke-virtual {p0}, Lmm/j;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/common/ui/window/WindowBounds;

    return-object p0
.end method
