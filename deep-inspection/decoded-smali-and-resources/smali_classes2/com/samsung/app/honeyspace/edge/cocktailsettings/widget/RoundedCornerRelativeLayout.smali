.class public Lcom/samsung/app/honeyspace/edge/cocktailsettings/widget/RoundedCornerRelativeLayout;
.super Landroid/widget/RelativeLayout;
.source "SourceFile"


# instance fields
.field public final e:Li/b;


# direct methods
.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 1

    invoke-direct {p0, p1, p2}, Landroid/widget/RelativeLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    new-instance p2, Li/b;

    const/4 v0, 0x0

    invoke-direct {p2, p1, v0}, Li/b;-><init>(Landroid/content/Context;Z)V

    iput-object p2, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/widget/RoundedCornerRelativeLayout;->e:Li/b;

    const p1, 0x7f08026e

    invoke-virtual {p0, p1}, Landroid/view/View;->setBackgroundResource(I)V

    return-void
.end method

.method public static a(Landroid/content/Context;Landroid/view/View;)V
    .locals 4

    if-nez p1, :cond_0

    const-string p0, "Edge.RoundedCornerRelativeLayout"

    const-string p1, " setRoundedCornerNColor view is null"

    invoke-static {p0, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    :cond_0
    instance-of v0, p1, Lcom/samsung/app/honeyspace/edge/cocktailsettings/widget/RoundedCornerRelativeLayout;

    const v1, 0x7f0603fc

    if-eqz v0, :cond_1

    check-cast p1, Lcom/samsung/app/honeyspace/edge/cocktailsettings/widget/RoundedCornerRelativeLayout;

    invoke-virtual {p0, v1}, Landroid/content/Context;->getColor(I)I

    move-result v0

    iget-object v2, p1, Lcom/samsung/app/honeyspace/edge/cocktailsettings/widget/RoundedCornerRelativeLayout;->e:Li/b;

    const/16 v3, 0xf

    invoke-virtual {v2, v3}, Li/b;->d(I)V

    invoke-virtual {v2, v3, v0}, Li/b;->c(II)V

    invoke-static {p1}, Lhi/a;->Z0(Landroid/view/View;)V

    invoke-virtual {p0, v1}, Landroid/content/Context;->getColor(I)I

    move-result p0

    invoke-static {p1, p0}, Lhi/a;->Y0(Landroid/view/View;I)V

    goto :goto_0

    :cond_1
    invoke-static {p1}, Lhi/a;->Z0(Landroid/view/View;)V

    invoke-virtual {p0, v1}, Landroid/content/Context;->getColor(I)I

    move-result p0

    invoke-static {p1, p0}, Lhi/a;->Y0(Landroid/view/View;I)V

    :goto_0
    return-void
.end method


# virtual methods
.method public final dispatchDraw(Landroid/graphics/Canvas;)V
    .locals 1

    invoke-super {p0, p1}, Landroid/view/View;->dispatchDraw(Landroid/graphics/Canvas;)V

    iget-object p0, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/widget/RoundedCornerRelativeLayout;->e:Li/b;

    iget-object v0, p0, Li/b;->h:Landroid/graphics/Rect;

    invoke-virtual {p1, v0}, Landroid/graphics/Canvas;->getClipBounds(Landroid/graphics/Rect;)Z

    invoke-virtual {p0, p1}, Li/b;->b(Landroid/graphics/Canvas;)V

    return-void
.end method

.method public setRoundedCorners(I)V
    .locals 0

    iget-object p0, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/widget/RoundedCornerRelativeLayout;->e:Li/b;

    invoke-virtual {p0, p1}, Li/b;->d(I)V

    return-void
.end method
