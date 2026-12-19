.class public final synthetic Lgl/a;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field public final synthetic e:I

.field public final synthetic h:Lcom/sec/android/app/launcher/AddItemActivity;


# direct methods
.method public synthetic constructor <init>(Lcom/sec/android/app/launcher/AddItemActivity;I)V
    .locals 0

    iput p2, p0, Lgl/a;->e:I

    iput-object p1, p0, Lgl/a;->h:Lcom/sec/android/app/launcher/AddItemActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .locals 23

    move-object/from16 v0, p0

    const/4 v1, 0x0

    iget v2, v0, Lgl/a;->e:I

    const/4 v3, 0x1

    const/4 v4, 0x0

    iget-object v0, v0, Lgl/a;->h:Lcom/sec/android/app/launcher/AddItemActivity;

    const-string v5, "this$0"

    packed-switch v2, :pswitch_data_0

    goto/16 :goto_4

    :pswitch_0
    sget v2, Lcom/sec/android/app/launcher/AddItemActivity;->y:I

    invoke-static {v0, v5}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v2, v0, Lcom/sec/android/app/launcher/AddItemActivity;->s:Lmm/j;

    invoke-virtual {v2}, Lmm/j;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/honeyspace/sdk/source/CommonSettingsDataSource;

    invoke-interface {v2}, Lcom/honeyspace/sdk/source/CommonSettingsDataSource;->getWorkspaceLock()Lkotlinx/coroutines/flow/StateFlow;

    move-result-object v2

    invoke-interface {v2}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Boolean;

    invoke-virtual {v2}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-virtual {v0}, Lcom/sec/android/app/launcher/AddItemActivity;->q()V

    goto/16 :goto_3

    :cond_0
    iget-object v2, v0, Lcom/sec/android/app/launcher/AddItemActivity;->l:Landroid/content/pm/LauncherApps$PinItemRequest;

    if-eqz v2, :cond_1

    invoke-virtual {v2}, Landroid/content/pm/LauncherApps$PinItemRequest;->getRequestType()I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    goto :goto_0

    :cond_1
    move-object v2, v1

    :goto_0
    const-string v14, "format(format, *args)"

    if-nez v2, :cond_2

    goto/16 :goto_1

    :cond_2
    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v5

    if-ne v5, v3, :cond_6

    iget-object v2, v0, Lcom/sec/android/app/launcher/AddItemActivity;->l:Landroid/content/pm/LauncherApps$PinItemRequest;

    if-eqz v2, :cond_a

    invoke-virtual {v2}, Landroid/content/pm/LauncherApps$PinItemRequest;->getShortcutInfo()Landroid/content/pm/ShortcutInfo;

    move-result-object v11

    if-nez v11, :cond_3

    goto/16 :goto_2

    :cond_3
    invoke-virtual {v11}, Landroid/content/pm/ShortcutInfo;->getShortLabel()Ljava/lang/CharSequence;

    move-result-object v2

    invoke-virtual {v0, v11}, Lcom/sec/android/app/launcher/AddItemActivity;->l(Landroid/content/pm/ShortcutInfo;)Landroid/content/Intent;

    move-result-object v9

    invoke-virtual {v11}, Landroid/content/pm/ShortcutInfo;->getUserHandle()Landroid/os/UserHandle;

    move-result-object v10

    new-instance v7, Landroid/graphics/drawable/BitmapDrawable;

    invoke-virtual {v0}, Landroidx/appcompat/app/a;->getResources()Landroid/content/res/Resources;

    move-result-object v5

    iget-object v6, v0, Lcom/sec/android/app/launcher/AddItemActivity;->shortcutDataSource:Lcom/honeyspace/sdk/source/ShortcutDataSource;

    if-eqz v6, :cond_5

    invoke-interface {v6, v11}, Lcom/honeyspace/sdk/source/ShortcutDataSource;->getShortcutIcon(Landroid/content/pm/ShortcutInfo;)Landroid/graphics/Bitmap;

    move-result-object v6

    invoke-direct {v7, v5, v6}, Landroid/graphics/drawable/BitmapDrawable;-><init>(Landroid/content/res/Resources;Landroid/graphics/Bitmap;)V

    invoke-static {v0}, Landroidx/lifecycle/LifecycleOwnerKt;->getLifecycleScope(Landroidx/lifecycle/LifecycleOwner;)Landroidx/lifecycle/LifecycleCoroutineScope;

    move-result-object v15

    const/16 v16, 0x0

    const/16 v17, 0x0

    new-instance v18, Lgl/c;

    const/4 v12, 0x0

    move-object/from16 v5, v18

    move-object v6, v0

    move-object v8, v2

    invoke-direct/range {v5 .. v12}, Lgl/c;-><init>(Lcom/sec/android/app/launcher/AddItemActivity;Landroid/graphics/drawable/BitmapDrawable;Ljava/lang/CharSequence;Landroid/content/Intent;Landroid/os/UserHandle;Landroid/content/pm/ShortcutInfo;Lkotlin/coroutines/Continuation;)V

    const/16 v19, 0x3

    const/16 v20, 0x0

    invoke-static/range {v15 .. v20}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    invoke-virtual {v0}, Landroidx/appcompat/app/a;->getResources()Landroid/content/res/Resources;

    move-result-object v5

    const v6, 0x7f13003f

    invoke-virtual {v5, v6}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v5

    const-string v6, "resources.getString(R.string.added_on_home_screen)"

    invoke-static {v5, v6}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    new-array v6, v3, [Ljava/lang/Object;

    aput-object v2, v6, v4

    invoke-static {v6, v3}, Ljava/util/Arrays;->copyOf([Ljava/lang/Object;I)[Ljava/lang/Object;

    move-result-object v2

    invoke-static {v5, v2}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2, v14}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v0}, Landroidx/appcompat/app/a;->getResources()Landroid/content/res/Resources;

    move-result-object v5

    invoke-virtual {v5}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v5

    invoke-virtual {v5}, Landroid/content/res/Configuration;->getLayoutDirection()I

    move-result v5

    if-ne v5, v3, :cond_4

    const-string v3, "\u200f"

    invoke-virtual {v3, v2}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    :cond_4
    invoke-static {v0, v2, v4}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v2

    invoke-virtual {v2}, Landroid/widget/Toast;->show()V

    goto/16 :goto_2

    :cond_5
    const-string v0, "shortcutDataSource"

    invoke-static {v0}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v1

    :cond_6
    :goto_1
    if-nez v2, :cond_7

    goto/16 :goto_2

    :cond_7
    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    const/4 v5, 0x2

    if-ne v2, v5, :cond_a

    iget-object v2, v0, Lcom/sec/android/app/launcher/AddItemActivity;->l:Landroid/content/pm/LauncherApps$PinItemRequest;

    if-eqz v2, :cond_8

    invoke-virtual {v2, v0}, Landroid/content/pm/LauncherApps$PinItemRequest;->getAppWidgetProviderInfo(Landroid/content/Context;)Landroid/appwidget/AppWidgetProviderInfo;

    move-result-object v1

    :cond_8
    if-nez v1, :cond_9

    goto/16 :goto_3

    :cond_9
    iget-object v2, v0, Lcom/sec/android/app/launcher/AddItemActivity;->v:Lmm/j;

    invoke-virtual {v2}, Lmm/j;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/honeyspace/ui/common/widget/HoneyAppWidgetHost;

    invoke-virtual {v2}, Lcom/honeyspace/ui/common/widget/HoneyAppWidgetHost;->allocateAppWidgetId()I

    move-result v2

    invoke-virtual {v0, v1}, Lcom/sec/android/app/launcher/AddItemActivity;->m(Landroid/appwidget/AppWidgetProviderInfo;)[I

    move-result-object v15

    iget-object v5, v0, Lcom/sec/android/app/launcher/AddItemActivity;->p:Lmm/j;

    invoke-virtual {v5}, Lmm/j;->getValue()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/honeyspace/ui/common/widget/WidgetSizeUtil;

    aget v7, v15, v4

    aget v8, v15, v3

    const/4 v9, 0x0

    const/16 v16, 0x0

    const/4 v11, 0x0

    const/16 v12, 0x38

    const/4 v13, 0x0

    const/4 v10, 0x0

    move-object v6, v0

    invoke-static/range {v5 .. v13}, Lcom/honeyspace/ui/common/widget/WidgetSizeUtil;->getWidgetSizeOptions$default(Lcom/honeyspace/ui/common/widget/WidgetSizeUtil;Landroid/content/Context;IILandroid/graphics/Point;Ljava/util/ArrayList;Landroid/graphics/Point;ILjava/lang/Object;)Landroid/os/Bundle;

    move-result-object v11

    const-string v5, "appWidgetId"

    invoke-virtual {v11, v5, v2}, Landroid/os/BaseBundle;->putInt(Ljava/lang/String;I)V

    new-instance v5, Lcom/honeyspace/ui/common/widget/WidgetManagerHelper;

    invoke-direct {v5, v0}, Lcom/honeyspace/ui/common/widget/WidgetManagerHelper;-><init>(Landroid/content/Context;)V

    invoke-virtual {v5, v2, v1, v11}, Lcom/honeyspace/ui/common/widget/WidgetManagerHelper;->bindAppWidgetIdIfAllowed(ILandroid/appwidget/AppWidgetProviderInfo;Landroid/os/Bundle;)Z

    invoke-static {v0}, Landroidx/lifecycle/LifecycleOwnerKt;->getLifecycleScope(Landroidx/lifecycle/LifecycleOwner;)Landroidx/lifecycle/LifecycleCoroutineScope;

    move-result-object v17

    const/16 v18, 0x0

    const/16 v19, 0x0

    new-instance v20, Lgl/d;

    move-object/from16 v5, v20

    move-object v7, v1

    move-object v8, v15

    move v9, v2

    move-object/from16 v10, v16

    invoke-direct/range {v5 .. v10}, Lgl/d;-><init>(Lcom/sec/android/app/launcher/AddItemActivity;Landroid/appwidget/AppWidgetProviderInfo;[IILkotlin/coroutines/Continuation;)V

    const/16 v21, 0x3

    const/16 v22, 0x0

    invoke-static/range {v17 .. v22}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    invoke-virtual {v0}, Landroidx/appcompat/app/a;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f13040d

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v1

    const-string v2, "resources.getString(R.st\u2026get_added_to_home_screen)"

    invoke-static {v1, v2}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    new-array v2, v3, [Ljava/lang/Object;

    iget-object v5, v0, Lcom/sec/android/app/launcher/AddItemActivity;->x:Ljava/lang/String;

    aput-object v5, v2, v4

    invoke-static {v2, v3}, Ljava/util/Arrays;->copyOf([Ljava/lang/Object;I)[Ljava/lang/Object;

    move-result-object v2

    invoke-static {v1, v2}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1, v14}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {v0, v1, v4}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v1

    invoke-virtual {v1}, Landroid/widget/Toast;->show()V

    move-object v1, v11

    :cond_a
    :goto_2
    invoke-virtual {v0, v4}, Lcom/sec/android/app/launcher/AddItemActivity;->n(Z)V

    invoke-virtual {v0, v1}, Lcom/sec/android/app/launcher/AddItemActivity;->i(Landroid/os/Bundle;)V

    :goto_3
    invoke-virtual {v0}, Landroid/app/Activity;->finish()V

    return-void

    :goto_4
    sget v2, Lcom/sec/android/app/launcher/AddItemActivity;->y:I

    invoke-static {v0, v5}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v2, v0, Lcom/sec/android/app/launcher/AddItemActivity;->u:Lmm/j;

    invoke-virtual {v2}, Lmm/j;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/honeyspace/ui/common/drag/PinItemRequestHolder;

    invoke-virtual {v2}, Lcom/honeyspace/ui/common/drag/PinItemRequestHolder;->clearRequest()V

    iget-object v5, v0, Lcom/sec/android/app/launcher/AddItemActivity;->saLogging:Lcom/honeyspace/common/log/SALogging;

    if-eqz v5, :cond_d

    iget-object v1, v0, Lcom/sec/android/app/launcher/AddItemActivity;->l:Landroid/content/pm/LauncherApps$PinItemRequest;

    if-eqz v1, :cond_b

    invoke-virtual {v1}, Landroid/content/pm/LauncherApps$PinItemRequest;->getRequestType()I

    move-result v1

    if-ne v1, v3, :cond_b

    goto :goto_5

    :cond_b
    move v3, v4

    :goto_5
    if-eqz v3, :cond_c

    const-string v1, "106"

    goto :goto_6

    :cond_c
    const-string v1, "107"

    :goto_6
    move-object v7, v1

    const-string v8, "1042"

    const-wide/16 v9, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/16 v13, 0x38

    const/4 v14, 0x0

    move-object v6, v0

    invoke-static/range {v5 .. v14}, Lcom/honeyspace/common/log/SALogging;->insertEventLog$default(Lcom/honeyspace/common/log/SALogging;Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;JLjava/lang/String;Ljava/util/Map;ILjava/lang/Object;)V

    invoke-virtual {v0}, Landroid/app/Activity;->finish()V

    return-void

    :cond_d
    const-string v0, "saLogging"

    invoke-static {v0}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v1

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
