.class public Lcom/sec/android/secsetupwizardlib/view/BottomScrollView;
.super Landroid/widget/ScrollView;
.source "SourceFile"


# instance fields
.field public e:Z


# direct methods
.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 0

    invoke-direct {p0, p1, p2}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    const/4 p1, 0x0

    iput-boolean p1, p0, Lcom/sec/android/secsetupwizardlib/view/BottomScrollView;->e:Z

    return-void
.end method


# virtual methods
.method public getOnBottomReachedListener()Lem/a;
    .locals 0

    const/4 p0, 0x0

    return-object p0
.end method

.method public final onScrollChanged(IIII)V
    .locals 4

    invoke-virtual {p0}, Landroid/view/View;->isAttachedToWindow()Z

    move-result v0

    if-nez v0, :cond_0

    const/4 v0, 0x0

    goto :goto_0

    :cond_0
    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v0

    const/4 v1, 0x1

    sub-int/2addr v0, v1

    invoke-virtual {p0, v0}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/View;->getBottom()I

    move-result v0

    invoke-virtual {p0}, Landroid/view/View;->getHeight()I

    move-result v2

    invoke-virtual {p0}, Landroid/view/View;->getScrollY()I

    move-result v3

    add-int/2addr v3, v2

    if-gt v0, v3, :cond_1

    iput-boolean v1, p0, Lcom/sec/android/secsetupwizardlib/view/BottomScrollView;->e:Z

    :cond_1
    iget-boolean v0, p0, Lcom/sec/android/secsetupwizardlib/view/BottomScrollView;->e:Z

    :goto_0
    invoke-super {p0, p1, p2, p3, p4}, Landroid/view/View;->onScrollChanged(IIII)V

    return-void
.end method

.method public setOnBottomReachedListener(Lem/a;)V
    .locals 0

    return-void
.end method
