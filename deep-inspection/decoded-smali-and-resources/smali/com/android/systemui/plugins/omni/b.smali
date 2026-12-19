.class public final synthetic Lcom/android/systemui/plugins/omni/b;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/android/systemui/plugins/omni/MainThreadInitializedObject$ObjectProvider;
.implements La7/v;
.implements Lcom/honeyspace/gesture/presentation/PagedOrientationHandler$Int2DAction;
.implements Lcom/honeyspace/gesture/presentation/PagedOrientationHandler$Float2DAction;
.implements Lcom/honeyspace/gesture/presentation/TaskListContainer$ComputePageScrollsLogic;
.implements Lz6/k;
.implements Landroidx/picker/widget/t;
.implements Ls2/i;
.implements Lcom/samsung/lib/edge/frameworkreflector/RemoteViewsReflector$OnClickHandler;


# instance fields
.field public final synthetic e:I


# direct methods
.method public synthetic constructor <init>(I)V
    .locals 0

    iput p1, p0, Lcom/android/systemui/plugins/omni/b;->e:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final a(I)V
    .locals 0

    return-void
.end method

.method public final b(Lz6/g;I)V
    .locals 2

    sget p0, Lt9/n;->j:I

    iget-object p0, p1, Lz6/g;->g:Lcom/google/android/material/tabs/TabLayout;

    if-eqz p0, :cond_3

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p0

    const p2, 0x7f0802a5

    invoke-static {p0, p2}, Lk9/c;->E(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    move-result-object p0

    iput-object p0, p1, Lz6/g;->b:Landroid/graphics/drawable/Drawable;

    iget-object p0, p1, Lz6/g;->g:Lcom/google/android/material/tabs/TabLayout;

    iget p2, p0, Lcom/google/android/material/tabs/TabLayout;->A:I

    const/4 v0, 0x1

    if-eq p2, v0, :cond_0

    iget p2, p0, Lcom/google/android/material/tabs/TabLayout;->D:I

    const/4 v1, 0x2

    if-ne p2, v1, :cond_1

    :cond_0
    invoke-virtual {p0, v0}, Lcom/google/android/material/tabs/TabLayout;->y(Z)V

    :cond_1
    iget-object p0, p1, Lz6/g;->h:Lz6/i;

    if-eqz p0, :cond_2

    invoke-virtual {p0}, Lz6/i;->f()V

    :cond_2
    return-void

    :cond_3
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "Tab not attached to a TabLayout"

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public final c(Landroidx/preference/Preference;Ljava/io/Serializable;)Z
    .locals 0

    iget p0, p0, Lcom/android/systemui/plugins/omni/b;->e:I

    const/4 p1, 0x1

    packed-switch p0, :pswitch_data_0

    goto :goto_0

    :pswitch_0
    sget p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/fragment/HandleSettingFragment;->P:I

    return p1

    :goto_0
    sget p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/fragment/HandleSettingFragment;->P:I

    return p1

    nop

    :pswitch_data_0
    .packed-switch 0xa
        :pswitch_0
    .end packed-switch
.end method

.method public final call(Ljava/lang/Object;FF)V
    .locals 0

    .line 1
    iget p0, p0, Lcom/android/systemui/plugins/omni/b;->e:I

    packed-switch p0, :pswitch_data_0

    goto :goto_0

    :pswitch_0
    check-cast p1, Landroid/graphics/Canvas;

    invoke-virtual {p1, p2, p3}, Landroid/graphics/Canvas;->translate(FF)V

    return-void

    :goto_0
    check-cast p1, Landroid/graphics/Matrix;

    invoke-virtual {p1, p2, p3}, Landroid/graphics/Matrix;->postTranslate(FF)Z

    return-void

    :pswitch_data_0
    .packed-switch 0x5
        :pswitch_0
    .end packed-switch
.end method

.method public final call(Ljava/lang/Object;II)V
    .locals 0

    .line 2
    iget p0, p0, Lcom/android/systemui/plugins/omni/b;->e:I

    packed-switch p0, :pswitch_data_0

    goto :goto_0

    :pswitch_0
    check-cast p1, Landroid/view/View;

    invoke-virtual {p1, p2, p3}, Landroid/view/View;->scrollBy(II)V

    return-void

    :goto_0
    check-cast p1, Landroid/view/View;

    invoke-virtual {p1, p2, p3}, Landroid/view/View;->scrollTo(II)V

    return-void

    :pswitch_data_0
    .packed-switch 0x3
        :pswitch_0
    .end packed-switch
.end method

.method public final get(Landroid/content/Context;)Ljava/lang/Object;
    .locals 0

    invoke-static {p1}, Lcom/android/systemui/plugins/omni/AssistStateManager;->g(Landroid/content/Context;)Lcom/android/systemui/plugins/omni/AssistStateManager;

    move-result-object p0

    return-object p0
.end method

.method public final onClickHandler(Landroid/view/View;Landroid/app/PendingIntent;Landroid/content/Intent;)Z
    .locals 0

    sget p0, Lel/d;->x:I

    :try_start_0
    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p0

    invoke-static {p2, p0, p3}, Lhi/a;->c1(Landroid/app/PendingIntent;Landroid/content/Context;Landroid/content/Intent;)Z

    move-result p0
    :try_end_0
    .catch Ljava/lang/IllegalArgumentException; {:try_start_0 .. :try_end_0} :catch_0

    if-eqz p0, :cond_0

    goto :goto_0

    :cond_0
    const/4 p0, 0x1

    goto :goto_1

    :catch_0
    move-exception p0

    const-string p1, "Edge.PanelDescriptionView"

    invoke-virtual {p0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object p2

    invoke-static {p1, p2, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :goto_0
    const/4 p0, 0x0

    :goto_1
    return p0
.end method

.method public final shouldIncludeView(Landroid/view/View;)Z
    .locals 0

    invoke-static {p1}, Lcom/honeyspace/gesture/presentation/TaskListContainer;->b(Landroid/view/View;)Z

    move-result p0

    return p0
.end method
