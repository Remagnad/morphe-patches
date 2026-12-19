.class public Lcom/android/systemui/animation/view/LaunchableLinearLayout;
.super Landroid/widget/LinearLayout;
.source "SourceFile"

# interfaces
.implements Lcom/android/systemui/animation/LaunchableView;


# instance fields
.field private final delegate:Lcom/android/systemui/animation/LaunchableViewDelegate;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 1

    .line 1
    invoke-direct {p0, p1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 2
    new-instance p1, Lcom/android/systemui/animation/LaunchableViewDelegate;

    .line 3
    new-instance v0, Lcom/android/systemui/animation/view/LaunchableLinearLayout$delegate$1;

    invoke-direct {v0, p0}, Lcom/android/systemui/animation/view/LaunchableLinearLayout$delegate$1;-><init>(Lcom/android/systemui/animation/view/LaunchableLinearLayout;)V

    .line 4
    invoke-direct {p1, p0, v0}, Lcom/android/systemui/animation/LaunchableViewDelegate;-><init>(Landroid/view/View;Lum/c;)V

    iput-object p1, p0, Lcom/android/systemui/animation/view/LaunchableLinearLayout;->delegate:Lcom/android/systemui/animation/LaunchableViewDelegate;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 0

    .line 5
    invoke-direct {p0, p1, p2}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    .line 6
    new-instance p1, Lcom/android/systemui/animation/LaunchableViewDelegate;

    .line 7
    new-instance p2, Lcom/android/systemui/animation/view/LaunchableLinearLayout$delegate$1;

    invoke-direct {p2, p0}, Lcom/android/systemui/animation/view/LaunchableLinearLayout$delegate$1;-><init>(Lcom/android/systemui/animation/view/LaunchableLinearLayout;)V

    .line 8
    invoke-direct {p1, p0, p2}, Lcom/android/systemui/animation/LaunchableViewDelegate;-><init>(Landroid/view/View;Lum/c;)V

    iput-object p1, p0, Lcom/android/systemui/animation/view/LaunchableLinearLayout;->delegate:Lcom/android/systemui/animation/LaunchableViewDelegate;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .locals 0

    .line 9
    invoke-direct {p0, p1, p2, p3}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    .line 10
    new-instance p1, Lcom/android/systemui/animation/LaunchableViewDelegate;

    .line 11
    new-instance p2, Lcom/android/systemui/animation/view/LaunchableLinearLayout$delegate$1;

    invoke-direct {p2, p0}, Lcom/android/systemui/animation/view/LaunchableLinearLayout$delegate$1;-><init>(Lcom/android/systemui/animation/view/LaunchableLinearLayout;)V

    .line 12
    invoke-direct {p1, p0, p2}, Lcom/android/systemui/animation/LaunchableViewDelegate;-><init>(Landroid/view/View;Lum/c;)V

    iput-object p1, p0, Lcom/android/systemui/animation/view/LaunchableLinearLayout;->delegate:Lcom/android/systemui/animation/LaunchableViewDelegate;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;II)V
    .locals 0

    .line 13
    invoke-direct {p0, p1, p2, p3, p4}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;II)V

    .line 14
    new-instance p1, Lcom/android/systemui/animation/LaunchableViewDelegate;

    .line 15
    new-instance p2, Lcom/android/systemui/animation/view/LaunchableLinearLayout$delegate$1;

    invoke-direct {p2, p0}, Lcom/android/systemui/animation/view/LaunchableLinearLayout$delegate$1;-><init>(Lcom/android/systemui/animation/view/LaunchableLinearLayout;)V

    .line 16
    invoke-direct {p1, p0, p2}, Lcom/android/systemui/animation/LaunchableViewDelegate;-><init>(Landroid/view/View;Lum/c;)V

    iput-object p1, p0, Lcom/android/systemui/animation/view/LaunchableLinearLayout;->delegate:Lcom/android/systemui/animation/LaunchableViewDelegate;

    return-void
.end method

.method public static final synthetic access$setVisibility$s1127291599(Lcom/android/systemui/animation/view/LaunchableLinearLayout;I)V
    .locals 0

    invoke-super {p0, p1}, Landroid/view/View;->setVisibility(I)V

    return-void
.end method


# virtual methods
.method public setShouldBlockVisibilityChanges(Z)V
    .locals 0

    iget-object p0, p0, Lcom/android/systemui/animation/view/LaunchableLinearLayout;->delegate:Lcom/android/systemui/animation/LaunchableViewDelegate;

    invoke-virtual {p0, p1}, Lcom/android/systemui/animation/LaunchableViewDelegate;->setShouldBlockVisibilityChanges(Z)V

    return-void
.end method

.method public setVisibility(I)V
    .locals 0

    iget-object p0, p0, Lcom/android/systemui/animation/view/LaunchableLinearLayout;->delegate:Lcom/android/systemui/animation/LaunchableViewDelegate;

    invoke-virtual {p0, p1}, Lcom/android/systemui/animation/LaunchableViewDelegate;->setVisibility(I)V

    return-void
.end method
