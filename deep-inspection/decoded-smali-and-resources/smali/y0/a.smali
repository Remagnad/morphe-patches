.class public final Ly0/a;
.super Landroid/view/View$AccessibilityDelegate;
.source "SourceFile"


# instance fields
.field public final a:Ly0/c;


# direct methods
.method public constructor <init>(Ly0/c;)V
    .locals 0

    invoke-direct {p0}, Landroid/view/View$AccessibilityDelegate;-><init>()V

    iput-object p1, p0, Ly0/a;->a:Ly0/c;

    return-void
.end method


# virtual methods
.method public final dispatchPopulateAccessibilityEvent(Landroid/view/View;Landroid/view/accessibility/AccessibilityEvent;)Z
    .locals 0

    iget-object p0, p0, Ly0/a;->a:Ly0/c;

    invoke-virtual {p0, p1, p2}, Ly0/c;->dispatchPopulateAccessibilityEvent(Landroid/view/View;Landroid/view/accessibility/AccessibilityEvent;)Z

    move-result p0

    return p0
.end method

.method public final getAccessibilityNodeProvider(Landroid/view/View;)Landroid/view/accessibility/AccessibilityNodeProvider;
    .locals 0

    iget-object p0, p0, Ly0/a;->a:Ly0/c;

    invoke-virtual {p0, p1}, Ly0/c;->getAccessibilityNodeProvider(Landroid/view/View;)Lz0/k;

    move-result-object p0

    if-eqz p0, :cond_0

    iget-object p0, p0, Lz0/k;->a:Ljava/lang/Object;

    check-cast p0, Landroid/view/accessibility/AccessibilityNodeProvider;

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return-object p0
.end method

.method public final onInitializeAccessibilityEvent(Landroid/view/View;Landroid/view/accessibility/AccessibilityEvent;)V
    .locals 0

    iget-object p0, p0, Ly0/a;->a:Ly0/c;

    invoke-virtual {p0, p1, p2}, Ly0/c;->onInitializeAccessibilityEvent(Landroid/view/View;Landroid/view/accessibility/AccessibilityEvent;)V

    return-void
.end method

.method public final onInitializeAccessibilityNodeInfo(Landroid/view/View;Landroid/view/accessibility/AccessibilityNodeInfo;)V
    .locals 7

    new-instance v0, Lz0/g;

    invoke-direct {v0, p2}, Lz0/g;-><init>(Landroid/view/accessibility/AccessibilityNodeInfo;)V

    sget-object v1, Ly0/y0;->a:Ljava/util/WeakHashMap;

    new-instance v1, Ly0/g0;

    const v2, 0x7f0a05c7

    const/4 v3, 0x0

    invoke-direct {v1, v2, v3}, Ly0/g0;-><init>(II)V

    invoke-virtual {v1, p1}, Ly0/i0;->b(Landroid/view/View;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Boolean;

    const/4 v2, 0x1

    if-eqz v1, :cond_0

    invoke-virtual {v1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v1

    if-eqz v1, :cond_0

    move v1, v2

    goto :goto_0

    :cond_0
    move v1, v3

    :goto_0
    invoke-virtual {p2, v1}, Landroid/view/accessibility/AccessibilityNodeInfo;->setScreenReaderFocusable(Z)V

    new-instance v1, Ly0/g0;

    const/4 v4, 0x3

    const v5, 0x7f0a05bd

    invoke-direct {v1, v5, v4}, Ly0/g0;-><init>(II)V

    invoke-virtual {v1, p1}, Ly0/i0;->b(Landroid/view/View;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Boolean;

    if-eqz v1, :cond_1

    invoke-virtual {v1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v1

    if-eqz v1, :cond_1

    move v1, v2

    goto :goto_1

    :cond_1
    move v1, v3

    :goto_1
    invoke-virtual {p2, v1}, Landroid/view/accessibility/AccessibilityNodeInfo;->setHeading(Z)V

    new-instance v1, Ly0/g0;

    const/16 v4, 0x8

    const/16 v5, 0x1c

    const v6, 0x7f0a05be

    invoke-direct {v1, v6, v4, v5, v2}, Ly0/g0;-><init>(IIII)V

    invoke-virtual {v1, p1}, Ly0/i0;->b(Landroid/view/View;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/CharSequence;

    invoke-virtual {p2, v1}, Landroid/view/accessibility/AccessibilityNodeInfo;->setPaneTitle(Ljava/lang/CharSequence;)V

    new-instance v1, Ly0/g0;

    const v2, 0x7f0a05c8

    const/16 v4, 0x40

    const/16 v5, 0x1e

    const/4 v6, 0x2

    invoke-direct {v1, v2, v4, v5, v6}, Ly0/g0;-><init>(IIII)V

    invoke-virtual {v1, p1}, Ly0/i0;->b(Landroid/view/View;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/CharSequence;

    invoke-virtual {p2, v1}, Landroid/view/accessibility/AccessibilityNodeInfo;->setStateDescription(Ljava/lang/CharSequence;)V

    iget-object p0, p0, Ly0/a;->a:Ly0/c;

    invoke-virtual {p0, p1, v0}, Ly0/c;->onInitializeAccessibilityNodeInfo(Landroid/view/View;Lz0/g;)V

    invoke-virtual {p2}, Landroid/view/accessibility/AccessibilityNodeInfo;->getText()Ljava/lang/CharSequence;

    invoke-static {p1}, Ly0/c;->getActionList(Landroid/view/View;)Ljava/util/List;

    move-result-object p0

    :goto_2
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result p1

    if-ge v3, p1, :cond_2

    invoke-interface {p0, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lz0/f;

    invoke-virtual {v0, p1}, Lz0/g;->b(Lz0/f;)V

    add-int/lit8 v3, v3, 0x1

    goto :goto_2

    :cond_2
    return-void
.end method

.method public final onPopulateAccessibilityEvent(Landroid/view/View;Landroid/view/accessibility/AccessibilityEvent;)V
    .locals 0

    iget-object p0, p0, Ly0/a;->a:Ly0/c;

    invoke-virtual {p0, p1, p2}, Ly0/c;->onPopulateAccessibilityEvent(Landroid/view/View;Landroid/view/accessibility/AccessibilityEvent;)V

    return-void
.end method

.method public final onRequestSendAccessibilityEvent(Landroid/view/ViewGroup;Landroid/view/View;Landroid/view/accessibility/AccessibilityEvent;)Z
    .locals 0

    iget-object p0, p0, Ly0/a;->a:Ly0/c;

    invoke-virtual {p0, p1, p2, p3}, Ly0/c;->onRequestSendAccessibilityEvent(Landroid/view/ViewGroup;Landroid/view/View;Landroid/view/accessibility/AccessibilityEvent;)Z

    move-result p0

    return p0
.end method

.method public final performAccessibilityAction(Landroid/view/View;ILandroid/os/Bundle;)Z
    .locals 0

    iget-object p0, p0, Ly0/a;->a:Ly0/c;

    invoke-virtual {p0, p1, p2, p3}, Ly0/c;->performAccessibilityAction(Landroid/view/View;ILandroid/os/Bundle;)Z

    move-result p0

    return p0
.end method

.method public final sendAccessibilityEvent(Landroid/view/View;I)V
    .locals 0

    iget-object p0, p0, Ly0/a;->a:Ly0/c;

    invoke-virtual {p0, p1, p2}, Ly0/c;->sendAccessibilityEvent(Landroid/view/View;I)V

    return-void
.end method

.method public final sendAccessibilityEventUnchecked(Landroid/view/View;Landroid/view/accessibility/AccessibilityEvent;)V
    .locals 0

    iget-object p0, p0, Ly0/a;->a:Ly0/c;

    invoke-virtual {p0, p1, p2}, Ly0/c;->sendAccessibilityEventUnchecked(Landroid/view/View;Landroid/view/accessibility/AccessibilityEvent;)V

    return-void
.end method
