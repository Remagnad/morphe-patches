.class public final Lk/f;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/view/View$OnAttachStateChangeListener;


# instance fields
.field public final synthetic e:I

.field public final synthetic h:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(ILjava/lang/Object;)V
    .locals 0

    iput p1, p0, Lk/f;->e:I

    iput-object p2, p0, Lk/f;->h:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final onViewAttachedToWindow(Landroid/view/View;)V
    .locals 1

    iget v0, p0, Lk/f;->e:I

    iget-object p0, p0, Lk/f;->h:Ljava/lang/Object;

    packed-switch v0, :pswitch_data_0

    goto :goto_0

    :pswitch_0
    check-cast p0, La7/l;

    sget p1, La7/l;->A:I

    iget-object p1, p0, La7/l;->y:Lz0/d;

    if-eqz p1, :cond_0

    iget-object p1, p0, La7/l;->x:Landroid/view/accessibility/AccessibilityManager;

    if-eqz p1, :cond_0

    sget-object v0, Ly0/y0;->a:Ljava/util/WeakHashMap;

    invoke-static {p0}, Ly0/n0;->b(Landroid/view/View;)Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object p0, p0, La7/l;->y:Lz0/d;

    invoke-static {p1, p0}, Lz0/c;->a(Landroid/view/accessibility/AccessibilityManager;Lz0/d;)Z

    :cond_0
    :pswitch_1
    return-void

    :goto_0
    const-string v0, "v"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p0, Lqd/h;

    const-string v0, "onViewAttachedToWindow"

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Lqd/h;->d(Landroid/view/View;)V

    return-void

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1
        :pswitch_1
        :pswitch_1
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public final onViewDetachedFromWindow(Landroid/view/View;)V
    .locals 4

    iget v0, p0, Lk/f;->e:I

    const/4 v1, 0x0

    iget-object v2, p0, Lk/f;->h:Ljava/lang/Object;

    packed-switch v0, :pswitch_data_0

    goto :goto_0

    :pswitch_0
    check-cast v2, La7/l;

    sget p0, La7/l;->A:I

    iget-object p0, v2, La7/l;->y:Lz0/d;

    if-eqz p0, :cond_0

    iget-object p1, v2, La7/l;->x:Landroid/view/accessibility/AccessibilityManager;

    if-eqz p1, :cond_0

    invoke-static {p1, p0}, Lz0/c;->b(Landroid/view/accessibility/AccessibilityManager;Lz0/d;)Z

    :cond_0
    return-void

    :pswitch_1
    invoke-virtual {p1}, Landroid/view/View;->getViewTreeObserver()Landroid/view/ViewTreeObserver;

    move-result-object v0

    check-cast v2, Landroidx/preference/PreferenceFragmentCompat;

    iget-object v3, v2, Landroidx/preference/PreferenceFragmentCompat;->r:Landroid/view/ViewTreeObserver$OnPreDrawListener;

    invoke-virtual {v0, v3}, Landroid/view/ViewTreeObserver;->removeOnPreDrawListener(Landroid/view/ViewTreeObserver$OnPreDrawListener;)V

    invoke-virtual {p1, p0}, Landroid/view/View;->removeOnAttachStateChangeListener(Landroid/view/View$OnAttachStateChangeListener;)V

    iput-object v1, v2, Landroidx/preference/PreferenceFragmentCompat;->r:Landroid/view/ViewTreeObserver$OnPreDrawListener;

    return-void

    :pswitch_2
    invoke-virtual {p1}, Landroid/view/View;->getViewTreeObserver()Landroid/view/ViewTreeObserver;

    move-result-object v0

    check-cast v2, Landroidx/preference/PreferenceFragment;

    iget-object v3, v2, Landroidx/preference/PreferenceFragment;->q:Landroid/view/ViewTreeObserver$OnPreDrawListener;

    invoke-virtual {v0, v3}, Landroid/view/ViewTreeObserver;->removeOnPreDrawListener(Landroid/view/ViewTreeObserver$OnPreDrawListener;)V

    invoke-virtual {p1, p0}, Landroid/view/View;->removeOnAttachStateChangeListener(Landroid/view/View$OnAttachStateChangeListener;)V

    iput-object v1, v2, Landroidx/preference/PreferenceFragment;->q:Landroid/view/ViewTreeObserver$OnPreDrawListener;

    return-void

    :pswitch_3
    check-cast v2, Lk/e0;

    iget-object v0, v2, Lk/e0;->y:Landroid/view/ViewTreeObserver;

    if-eqz v0, :cond_2

    invoke-virtual {v0}, Landroid/view/ViewTreeObserver;->isAlive()Z

    move-result v0

    if-nez v0, :cond_1

    invoke-virtual {p1}, Landroid/view/View;->getViewTreeObserver()Landroid/view/ViewTreeObserver;

    move-result-object v0

    iput-object v0, v2, Lk/e0;->y:Landroid/view/ViewTreeObserver;

    :cond_1
    iget-object v0, v2, Lk/e0;->y:Landroid/view/ViewTreeObserver;

    iget-object v1, v2, Lk/e0;->s:Lk/e;

    invoke-virtual {v0, v1}, Landroid/view/ViewTreeObserver;->removeGlobalOnLayoutListener(Landroid/view/ViewTreeObserver$OnGlobalLayoutListener;)V

    :cond_2
    invoke-virtual {p1, p0}, Landroid/view/View;->removeOnAttachStateChangeListener(Landroid/view/View$OnAttachStateChangeListener;)V

    return-void

    :pswitch_4
    invoke-static {v2}, Landroid/support/v4/media/e;->w(Ljava/lang/Object;)V

    throw v1

    :goto_0
    const-string p0, "v"

    invoke-static {p1, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    return-void

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
