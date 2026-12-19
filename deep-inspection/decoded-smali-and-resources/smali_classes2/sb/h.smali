.class public final Lsb/h;
.super Lsb/j;
.source "SourceFile"


# instance fields
.field public final H:Lcom/honeyspace/ui/common/util/TaskbarUtil;

.field public final I:I

.field public final J:Lmm/j;


# direct methods
.method public constructor <init>(Landroid/content/Context;Lcom/honeyspace/common/ui/window/WindowBounds;Lcom/honeyspace/ui/common/util/TaskbarUtil;)V
    .locals 1

    const-string v0, "context"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "windowBounds"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "taskbarUtil"

    invoke-static {p3, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0, p1, p2}, Lsb/j;-><init>(Landroid/content/Context;Lcom/honeyspace/common/ui/window/WindowBounds;)V

    iput-object p3, p0, Lsb/h;->H:Lcom/honeyspace/ui/common/util/TaskbarUtil;

    invoke-virtual {p2}, Lcom/honeyspace/common/ui/window/WindowBounds;->getHeight()I

    move-result p1

    iget-object p2, p0, Lsb/f;->a:Landroid/content/Context;

    invoke-virtual {p3, p2}, Lcom/honeyspace/ui/common/util/TaskbarUtil;->getTaskbarHeight(Landroid/content/Context;)I

    move-result p2

    sub-int/2addr p1, p2

    iput p1, p0, Lsb/h;->I:I

    new-instance p1, Lr9/b;

    const/16 p2, 0x14

    invoke-direct {p1, p2, p0}, Lr9/b;-><init>(ILjava/lang/Object;)V

    invoke-static {p1}, Lgi/k;->G(Lum/a;)Lmm/j;

    move-result-object p1

    iput-object p1, p0, Lsb/h;->J:Lmm/j;

    return-void
.end method


# virtual methods
.method public final b()I
    .locals 0

    iget p0, p0, Lsb/h;->I:I

    return p0
.end method

.method public final i()I
    .locals 0

    iget-object p0, p0, Lsb/h;->J:Lmm/j;

    invoke-virtual {p0}, Lmm/j;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Number;

    invoke-virtual {p0}, Ljava/lang/Number;->intValue()I

    move-result p0

    return p0
.end method
