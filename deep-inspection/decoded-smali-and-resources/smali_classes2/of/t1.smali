.class public final synthetic Lof/t1;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/view/View$OnTouchListener;


# instance fields
.field public final synthetic e:Lof/n2;

.field public final synthetic h:Landroid/content/Context;

.field public final synthetic i:I

.field public final synthetic j:Landroid/graphics/Point;

.field public final synthetic k:Llf/h0;


# direct methods
.method public synthetic constructor <init>(Lof/n2;Landroid/content/Context;ILandroid/graphics/Point;Llf/h0;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lof/t1;->e:Lof/n2;

    iput-object p2, p0, Lof/t1;->h:Landroid/content/Context;

    iput p3, p0, Lof/t1;->i:I

    iput-object p4, p0, Lof/t1;->j:Landroid/graphics/Point;

    iput-object p5, p0, Lof/t1;->k:Llf/h0;

    return-void
.end method


# virtual methods
.method public final onTouch(Landroid/view/View;Landroid/view/MotionEvent;)Z
    .locals 6

    iget-object v0, p0, Lof/t1;->e:Lof/n2;

    iget v2, p0, Lof/t1;->i:I

    iget-object v3, p0, Lof/t1;->j:Landroid/graphics/Point;

    iget-object v4, p0, Lof/t1;->k:Llf/h0;

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getAction()I

    move-result v1

    if-nez v1, :cond_0

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getButtonState()I

    move-result p2

    const/4 v1, 0x2

    if-ne p2, v1, :cond_0

    const-string p2, "context"

    iget-object v1, p0, Lof/t1;->h:Landroid/content/Context;

    invoke-static {v1, p2}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    const-string p0, "view"

    invoke-static {p1, p0}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    move-object v5, p1

    invoke-static/range {v0 .. v5}, Lof/n2;->a(Lof/n2;Landroid/content/Context;ILandroid/graphics/Point;Llf/h0;Landroid/view/View;)Z

    :cond_0
    const/4 p0, 0x0

    return p0
.end method
