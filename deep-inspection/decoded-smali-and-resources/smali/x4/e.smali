.class public final synthetic Lx4/e;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/view/View$OnApplyWindowInsetsListener;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:Landroidx/activity/i;


# direct methods
.method public synthetic constructor <init>(Landroidx/activity/i;I)V
    .locals 0

    iput p2, p0, Lx4/e;->a:I

    iput-object p1, p0, Lx4/e;->b:Landroidx/activity/i;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final onApplyWindowInsets(Landroid/view/View;Landroid/view/WindowInsets;)Landroid/view/WindowInsets;
    .locals 6

    iget p1, p0, Lx4/e;->a:I

    const-string v0, "onApplyWindowInsets, update windowBounds"

    const-string v1, " -> "

    const-string v2, "onApplyWindowInsets, "

    const-string v3, "insets"

    iget-object p0, p0, Lx4/e;->b:Landroidx/activity/i;

    packed-switch p1, :pswitch_data_0

    goto :goto_0

    :pswitch_0
    check-cast p0, Lcom/android/quickstep/RecentsActivity;

    invoke-static {p2, v3}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    sget p1, Lcom/android/quickstep/RecentsActivity;->n:I

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {}, Landroid/view/WindowInsets$Type;->systemBars()I

    move-result p1

    invoke-static {}, Landroid/view/WindowInsets$Type;->displayCutout()I

    move-result v3

    or-int/2addr p1, v3

    invoke-virtual {p2, p1}, Landroid/view/WindowInsets;->getInsetsIgnoringVisibility(I)Landroid/graphics/Insets;

    move-result-object p1

    invoke-virtual {p0}, Lcom/android/quickstep/RecentsActivity;->d()Lh8/y2;

    move-result-object v3

    invoke-virtual {v3, p0}, Lh8/y2;->getWindowBound(Landroid/content/Context;)Lcom/honeyspace/common/ui/window/WindowBounds;

    move-result-object v3

    invoke-virtual {v3}, Lcom/honeyspace/common/ui/window/WindowBounds;->getInsetsIgnoreCutout()Landroid/graphics/Insets;

    move-result-object v4

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {p0, v1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-virtual {v3}, Lcom/honeyspace/common/ui/window/WindowBounds;->getInsetsIgnoreCutout()Landroid/graphics/Insets;

    move-result-object v1

    invoke-static {p1, v1}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_0

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->warn(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-virtual {v3, p0}, Lcom/honeyspace/common/ui/window/WindowBounds;->update(Landroid/content/Context;)V

    iget-object p0, p0, Lcom/android/quickstep/RecentsActivity;->k:Lcom/honeyspace/sdk/Honey;

    if-eqz p0, :cond_0

    invoke-interface {p0}, Lcom/honeyspace/sdk/Honey;->onUpdateWindowBounds()V

    :cond_0
    return-object p2

    :goto_0
    check-cast p0, Lcom/sec/android/app/launcher/apppicker/AppPickerActivity;

    invoke-static {p2, v3}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    sget p1, Lcom/sec/android/app/launcher/apppicker/AppPickerActivity;->o:I

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {}, Landroid/view/WindowInsets$Type;->systemBars()I

    move-result p1

    invoke-static {}, Landroid/view/WindowInsets$Type;->displayCutout()I

    move-result v3

    or-int/2addr p1, v3

    invoke-virtual {p2, p1}, Landroid/view/WindowInsets;->getInsetsIgnoringVisibility(I)Landroid/graphics/Insets;

    move-result-object p1

    invoke-virtual {p0}, Lcom/sec/android/app/launcher/apppicker/AppPickerActivity;->i()Lh8/y2;

    move-result-object v3

    invoke-virtual {v3, p0}, Lh8/y2;->getWindowBound(Landroid/content/Context;)Lcom/honeyspace/common/ui/window/WindowBounds;

    move-result-object v3

    invoke-virtual {v3}, Lcom/honeyspace/common/ui/window/WindowBounds;->getInsetsIgnoreCutout()Landroid/graphics/Insets;

    move-result-object v4

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {p0, v1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-virtual {v3}, Lcom/honeyspace/common/ui/window/WindowBounds;->getInsetsIgnoreCutout()Landroid/graphics/Insets;

    move-result-object v1

    invoke-static {p1, v1}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_1

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->warn(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-virtual {v3, p0}, Lcom/honeyspace/common/ui/window/WindowBounds;->update(Landroid/content/Context;)V

    iget-object p0, p0, Lcom/sec/android/app/launcher/apppicker/AppPickerActivity;->k:Lcom/honeyspace/sdk/Honey;

    if-eqz p0, :cond_1

    invoke-interface {p0}, Lcom/honeyspace/sdk/Honey;->onUpdateWindowBounds()V

    :cond_1
    return-object p2

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
