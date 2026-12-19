.class public final Lm7/b;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/view/ViewTreeObserver$OnPreDrawListener;


# instance fields
.field public final synthetic e:Landroid/widget/TextView;

.field public final synthetic h:Lm7/c;


# direct methods
.method public constructor <init>(Lm7/c;Landroid/widget/TextView;)V
    .locals 0

    iput-object p1, p0, Lm7/b;->h:Lm7/c;

    iput-object p2, p0, Lm7/b;->e:Landroid/widget/TextView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final onPreDraw()Z
    .locals 3

    iget-object v0, p0, Lm7/b;->e:Landroid/widget/TextView;

    invoke-virtual {v0}, Landroid/view/View;->getViewTreeObserver()Landroid/view/ViewTreeObserver;

    move-result-object v1

    invoke-virtual {v1, p0}, Landroid/view/ViewTreeObserver;->removeOnPreDrawListener(Landroid/view/ViewTreeObserver$OnPreDrawListener;)V

    invoke-virtual {v0}, Landroid/widget/TextView;->getLineCount()I

    move-result v1

    iget-object p0, p0, Lm7/b;->h:Lm7/c;

    iget v2, p0, Lm7/c;->f:I

    if-le v1, v2, :cond_0

    iget v1, p0, Lm7/c;->d:F

    const/4 v2, 0x0

    invoke-virtual {v0, v2, v1}, Landroid/widget/TextView;->setTextSize(IF)V

    iget v1, p0, Lm7/c;->e:F

    iget p0, p0, Lm7/c;->d:F

    add-float/2addr v1, p0

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result p0

    invoke-virtual {v0, p0}, Landroid/widget/TextView;->setLineHeight(I)V

    invoke-virtual {v0}, Landroid/view/View;->invalidate()V

    return v2

    :cond_0
    const/4 p0, 0x1

    return p0
.end method
