.class public final Lla/f;
.super Lkotlin/jvm/internal/k;
.source "SourceFile"

# interfaces
.implements Lum/e;


# instance fields
.field public final synthetic e:I

.field public final synthetic h:Ljava/lang/Object;

.field public final synthetic i:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(ILjava/lang/Object;Ljava/lang/Object;)V
    .locals 0

    iput p1, p0, Lla/f;->e:I

    iput-object p2, p0, Lla/f;->h:Ljava/lang/Object;

    iput-object p3, p0, Lla/f;->i:Ljava/lang/Object;

    const/4 p1, 0x2

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/k;-><init>(I)V

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 11

    sget-object v0, Lmm/n;->a:Lmm/n;

    iget v1, p0, Lla/f;->e:I

    const/4 v2, 0x0

    iget-object v3, p0, Lla/f;->i:Ljava/lang/Object;

    iget-object v4, p0, Lla/f;->h:Ljava/lang/Object;

    packed-switch v1, :pswitch_data_0

    goto/16 :goto_2

    .line 33
    :pswitch_0
    check-cast p1, Landroid/graphics/Bitmap;

    check-cast p2, Landroid/graphics/Bitmap;

    const-string p0, "light"

    .line 34
    invoke-static {p1, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string p0, "dark"

    invoke-static {p2, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    .line 35
    check-cast v4, Ltd/b;

    .line 36
    iget-object p0, v4, Ltd/b;->b:Ljava/util/HashMap;

    .line 37
    check-cast v3, Ljava/lang/String;

    new-instance v1, Landroid/graphics/drawable/LayerDrawable;

    const/4 v5, 0x2

    new-array v5, v5, [Landroid/graphics/drawable/BitmapDrawable;

    .line 38
    new-instance v6, Landroid/graphics/drawable/BitmapDrawable;

    iget-object v4, v4, Ltd/b;->a:Landroid/content/Context;

    invoke-virtual {v4}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v7

    invoke-direct {v6, v7, p1}, Landroid/graphics/drawable/BitmapDrawable;-><init>(Landroid/content/res/Resources;Landroid/graphics/Bitmap;)V

    aput-object v6, v5, v2

    .line 39
    new-instance p1, Landroid/graphics/drawable/BitmapDrawable;

    invoke-virtual {v4}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    invoke-direct {p1, v2, p2}, Landroid/graphics/drawable/BitmapDrawable;-><init>(Landroid/content/res/Resources;Landroid/graphics/Bitmap;)V

    const/4 p2, 0x1

    aput-object p1, v5, p2

    .line 40
    invoke-direct {v1, v5}, Landroid/graphics/drawable/LayerDrawable;-><init>([Landroid/graphics/drawable/Drawable;)V

    invoke-virtual {p0, v3, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-object v0

    .line 41
    :pswitch_1
    check-cast p1, Lcom/honeyspace/ui/common/drag/DropTarget;

    check-cast p2, Lcom/honeyspace/ui/common/drag/DragInfo;

    invoke-virtual {p0, p1, p2}, Lla/f;->invoke(Lcom/honeyspace/ui/common/drag/DropTarget;Lcom/honeyspace/ui/common/drag/DragInfo;)V

    return-object v0

    .line 42
    :pswitch_2
    check-cast p1, Lcom/honeyspace/ui/common/drag/DropTarget;

    check-cast p2, Lcom/honeyspace/ui/common/drag/DragInfo;

    invoke-virtual {p0, p1, p2}, Lla/f;->invoke(Lcom/honeyspace/ui/common/drag/DropTarget;Lcom/honeyspace/ui/common/drag/DragInfo;)V

    return-object v0

    .line 43
    :pswitch_3
    check-cast p1, Landroid/view/View;

    check-cast p2, Llb/a;

    const-string p0, "view"

    .line 44
    invoke-static {p1, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string p0, "item"

    invoke-static {p2, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    .line 45
    check-cast v4, Lnb/l;

    new-instance p0, Ljava/lang/StringBuilder;

    const-string v1, "onLongClicked "

    invoke-direct {p0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v4, p0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    .line 46
    invoke-virtual {v4}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getHoneyPotScope()Lkotlinx/coroutines/CoroutineScope;

    move-result-object v5

    const/4 v6, 0x0

    const/4 v7, 0x0

    new-instance v8, Lnb/g;

    const/4 p0, 0x0

    invoke-direct {v8, v4, p0}, Lnb/g;-><init>(Lnb/l;Lkotlin/coroutines/Continuation;)V

    const/4 v9, 0x3

    const/4 v10, 0x0

    invoke-static/range {v5 .. v10}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    .line 47
    iget-object v1, v4, Lnb/l;->m:Lob/b;

    if-eqz v1, :cond_2

    .line 48
    iget-object v1, p2, Llb/a;->e:Lcom/honeyspace/sdk/source/entity/IconItem;

    instance-of v4, v1, Lcom/honeyspace/sdk/source/entity/AppItem;

    if-eqz v4, :cond_0

    check-cast v1, Lcom/honeyspace/sdk/source/entity/AppItem;

    goto :goto_0

    :cond_0
    move-object v1, p0

    :goto_0
    if-eqz v1, :cond_2

    .line 49
    new-instance v4, Landroid/content/Intent;

    invoke-direct {v4}, Landroid/content/Intent;-><init>()V

    .line 50
    iget-object p2, p2, Llb/a;->h:Lcom/honeyspace/ui/common/util/GroupTask;

    if-eqz p2, :cond_1

    .line 51
    invoke-virtual {p2}, Lcom/honeyspace/ui/common/util/GroupTask;->getTask1()Lcom/android/systemui/shared/recents/model/Task;

    move-result-object p2

    if-eqz p2, :cond_1

    iget-object p2, p2, Lcom/android/systemui/shared/recents/model/Task;->key:Lcom/android/systemui/shared/recents/model/Task$TaskKey;

    if-eqz p2, :cond_1

    iget p2, p2, Lcom/android/systemui/shared/recents/model/Task$TaskKey;->id:I

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    goto :goto_1

    :cond_1
    move-object p2, p0

    :goto_1
    const-string v5, "android.intent.extra.TASK_ID"

    invoke-virtual {v4, v5, p2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/io/Serializable;)Landroid/content/Intent;

    .line 52
    invoke-virtual {v1}, Lcom/honeyspace/sdk/source/entity/AppItem;->getComponent()Lcom/honeyspace/sdk/source/entity/ComponentKey;

    move-result-object p2

    invoke-virtual {p2}, Lcom/honeyspace/sdk/source/entity/ComponentKey;->getUser()Landroid/os/UserHandle;

    move-result-object p2

    const-string v5, "android.intent.extra.USER"

    invoke-virtual {v4, v5, p2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Landroid/os/Parcelable;)Landroid/content/Intent;

    const-string p2, "taskbar"

    .line 53
    invoke-static {v4, p2}, Lcom/honeyspace/common/utils/IntentExtensionKt;->putExtraForDnDSaLogging(Landroid/content/Intent;Ljava/lang/String;)V

    .line 54
    new-instance p2, Lob/a;

    invoke-direct {p2, p1, v2}, Lob/a;-><init>(Landroid/view/View;I)V

    .line 55
    new-instance v2, Landroid/content/ClipDescription;

    invoke-virtual {v1}, Lcom/honeyspace/sdk/source/entity/AppItem;->getLabel()Landroidx/lifecycle/MutableLiveData;

    move-result-object v1

    invoke-virtual {v1}, Landroidx/lifecycle/LiveData;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/CharSequence;

    const-string v5, "application/vnd.android.task"

    filled-new-array {v5}, [Ljava/lang/String;

    move-result-object v5

    invoke-direct {v2, v1, v5}, Landroid/content/ClipDescription;-><init>(Ljava/lang/CharSequence;[Ljava/lang/String;)V

    .line 56
    new-instance v1, Landroid/content/ClipData;

    new-instance v5, Landroid/content/ClipData$Item;

    invoke-direct {v5, v4}, Landroid/content/ClipData$Item;-><init>(Landroid/content/Intent;)V

    invoke-direct {v1, v2, v5}, Landroid/content/ClipData;-><init>(Landroid/content/ClipDescription;Landroid/content/ClipData$Item;)V

    const/16 v2, 0xb00

    .line 57
    invoke-virtual {p1, v1, p2, p0, v2}, Landroid/view/View;->startDragAndDrop(Landroid/content/ClipData;Landroid/view/View$DragShadowBuilder;Ljava/lang/Object;I)Z

    .line 58
    :cond_2
    check-cast v3, Landroid/content/Context;

    const-string p1, "content://com.samsung.app.honeyspace.edge.settings.cocktailbaruicontrollerprovider"

    .line 59
    invoke-static {p1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object p1

    .line 60
    new-instance p2, Landroid/os/Bundle;

    invoke-direct {p2}, Landroid/os/Bundle;-><init>()V

    .line 61
    invoke-virtual {v3}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v1

    const-string v2, "closeCocktailPanel"

    invoke-virtual {v1, p1, v2, p0, p2}, Landroid/content/ContentResolver;->call(Landroid/net/Uri;Ljava/lang/String;Ljava/lang/String;Landroid/os/Bundle;)Landroid/os/Bundle;

    return-object v0

    .line 62
    :pswitch_4
    check-cast p1, Lcom/honeyspace/sdk/source/entity/PairAppsItem;

    check-cast p2, Landroid/content/Context;

    const-string p0, "pairAppsItem"

    .line 63
    invoke-static {p1, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string p0, "context"

    invoke-static {p2, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    .line 64
    check-cast v4, Leb/r2;

    .line 65
    iget-object p0, v4, Leb/r2;->e:Lhb/i0;

    .line 66
    check-cast v3, Landroid/view/View;

    invoke-virtual {p0, v3, p1, p2}, Lhb/i0;->v(Landroid/view/View;Lcom/honeyspace/sdk/source/entity/PairAppsItem;Landroid/content/Context;)V

    return-object v0

    .line 67
    :pswitch_5
    check-cast p1, Lcom/honeyspace/ui/common/drag/DropTarget;

    check-cast p2, Lcom/honeyspace/ui/common/drag/DragInfo;

    invoke-virtual {p0, p1, p2}, Lla/f;->invoke(Lcom/honeyspace/ui/common/drag/DropTarget;Lcom/honeyspace/ui/common/drag/DragInfo;)V

    return-object v0

    .line 68
    :pswitch_6
    check-cast p1, Lcom/honeyspace/ui/common/drag/DropTarget;

    check-cast p2, Lcom/honeyspace/ui/common/drag/DragInfo;

    invoke-virtual {p0, p1, p2}, Lla/f;->invoke(Lcom/honeyspace/ui/common/drag/DropTarget;Lcom/honeyspace/ui/common/drag/DragInfo;)V

    return-object v0

    .line 69
    :goto_2
    check-cast p1, Lcom/honeyspace/ui/common/drag/DropTarget;

    check-cast p2, Lcom/honeyspace/ui/common/drag/DragInfo;

    invoke-virtual {p0, p1, p2}, Lla/f;->invoke(Lcom/honeyspace/ui/common/drag/DropTarget;Lcom/honeyspace/ui/common/drag/DragInfo;)V

    return-object v0

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public final invoke(Lcom/honeyspace/ui/common/drag/DropTarget;Lcom/honeyspace/ui/common/drag/DragInfo;)V
    .locals 7

    iget v0, p0, Lla/f;->e:I

    const-string v1, "dragInfo"

    iget-object v2, p0, Lla/f;->i:Ljava/lang/Object;

    iget-object p0, p0, Lla/f;->h:Ljava/lang/Object;

    const-string v3, "dropTarget"

    packed-switch v0, :pswitch_data_0

    :pswitch_0
    goto/16 :goto_4

    .line 1
    :pswitch_1
    invoke-static {p1, v3}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {p2, v1}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    .line 2
    check-cast p0, Lcom/honeyspace/ui/common/drag/DragAnimationOperator;

    invoke-interface {p0}, Lcom/honeyspace/ui/common/drag/DragAnimationOperator;->finish()V

    .line 3
    check-cast v2, Lic/t;

    invoke-virtual {v2, p1, p2}, Lic/o;->t(Lcom/honeyspace/ui/common/drag/DropTarget;Lcom/honeyspace/ui/common/drag/DragInfo;)V

    return-void

    .line 4
    :pswitch_2
    invoke-static {p1, v3}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {p2, v1}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    .line 5
    check-cast p0, Lcom/honeyspace/ui/common/drag/DragAnimationOperator;

    invoke-interface {p0}, Lcom/honeyspace/ui/common/drag/DragAnimationOperator;->finish()V

    .line 6
    check-cast v2, Lic/q;

    invoke-virtual {v2, p1, p2}, Lic/o;->t(Lcom/honeyspace/ui/common/drag/DropTarget;Lcom/honeyspace/ui/common/drag/DragInfo;)V

    return-void

    .line 7
    :pswitch_3
    invoke-static {p1, v3}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "dragView"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    .line 8
    check-cast p0, Lcom/honeyspace/ui/common/drag/DragAnimationOperator;

    invoke-interface {p0}, Lcom/honeyspace/ui/common/drag/DragAnimationOperator;->finish()V

    .line 9
    check-cast v2, Leb/m2;

    .line 10
    iget-object p0, v2, Leb/m2;->e:Lhb/i0;

    .line 11
    invoke-virtual {p0, p1, p2}, Lhb/i0;->u(Lcom/honeyspace/ui/common/drag/DropTarget;Lcom/honeyspace/ui/common/drag/DragInfo;)V

    return-void

    .line 12
    :pswitch_4
    invoke-static {p1, v3}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {p2, v1}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    .line 13
    check-cast p0, Lcom/honeyspace/ui/common/drag/DragAnimationOperator;

    if-eqz p0, :cond_0

    invoke-interface {p0}, Lcom/honeyspace/ui/common/drag/DragAnimationOperator;->finish()V

    .line 14
    :cond_0
    check-cast v2, Lla/h;

    .line 15
    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 16
    sget-object p0, Lcom/honeyspace/ui/common/drag/DropTarget$AppsFolder;->INSTANCE:Lcom/honeyspace/ui/common/drag/DropTarget$AppsFolder;

    invoke-static {p1, p0}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    const/4 v0, 0x0

    const/4 v1, 0x1

    iget-object v3, v2, Lla/h;->e:Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;

    if-eqz p0, :cond_1

    sget-object p0, Lcom/honeyspace/sdk/HoneyType;->APPLIST:Lcom/honeyspace/sdk/HoneyType;

    invoke-virtual {p2, p0}, Lcom/honeyspace/ui/common/drag/DragInfo;->from(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_1

    const/4 p0, 0x2

    .line 17
    invoke-static {v0, p0, v3, v1}, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;->r0(IILcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;Z)V

    goto/16 :goto_3

    .line 18
    :cond_1
    sget-object p0, Lcom/honeyspace/ui/common/drag/DropTarget$AppsList;->INSTANCE:Lcom/honeyspace/ui/common/drag/DropTarget$AppsList;

    invoke-static {p1, p0}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_6

    .line 19
    invoke-virtual {p2}, Lcom/honeyspace/ui/common/drag/DragInfo;->getDragItems()Ljava/util/List;

    move-result-object p0

    .line 20
    invoke-interface {p0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_2
    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result p1

    if-eqz p1, :cond_6

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/honeyspace/ui/common/drag/DragItem;

    .line 21
    iget-object p2, v2, Lla/h;->h:Ljava/util/ArrayList;

    invoke-interface {p2}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :cond_3
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_5

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    move-object v5, v4

    check-cast v5, Lha/e;

    invoke-virtual {v5}, Lha/e;->c()Lcom/honeyspace/sdk/source/entity/IconItem;

    move-result-object v5

    invoke-interface {v5}, Lcom/honeyspace/sdk/source/entity/BaseItem;->getId()I

    move-result v5

    invoke-virtual {p1}, Lcom/honeyspace/ui/common/drag/DragItem;->getItem()Lcom/honeyspace/sdk/source/entity/BaseItem;

    move-result-object v6

    invoke-interface {v6}, Lcom/honeyspace/sdk/source/entity/BaseItem;->getId()I

    move-result v6

    if-ne v5, v6, :cond_4

    move v5, v1

    goto :goto_1

    :cond_4
    move v5, v0

    :goto_1
    if-eqz v5, :cond_3

    goto :goto_2

    :cond_5
    const/4 v4, 0x0

    :goto_2
    check-cast v4, Lha/e;

    if-eqz v4, :cond_2

    .line 22
    invoke-virtual {p1}, Lcom/honeyspace/ui/common/drag/DragItem;->getView()Landroid/view/View;

    move-result-object p1

    if-eqz p1, :cond_2

    .line 23
    iget-object p2, v2, Lla/h;->i:Ljava/util/ArrayList;

    invoke-virtual {p2}, Ljava/util/ArrayList;->size()I

    move-result v5

    invoke-virtual {v4}, Lha/e;->d()I

    move-result v6

    if-le v5, v6, :cond_2

    .line 24
    invoke-virtual {v4}, Lha/e;->d()I

    move-result v5

    invoke-virtual {p2, v5}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lga/a;

    iget-object p2, p2, Lga/a;->e:Lcom/honeyspace/ui/honeypots/applist/presentation/ApplistCellLayout;

    .line 25
    iget v5, v3, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;->n0:F

    .line 26
    iget v6, v3, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;->o0:F

    .line 27
    invoke-virtual {v4}, Lha/e;->e()I

    move-result v4

    .line 28
    invoke-virtual {p2, p1, v5, v6, v4}, Lcom/honeyspace/ui/common/CellLayout;->dropViewToCell(Landroid/view/View;FFI)V

    goto :goto_0

    :cond_6
    :goto_3
    return-void

    .line 29
    :goto_4
    invoke-static {p1, v3}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {p2, v1}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    .line 30
    check-cast p0, Lcom/honeyspace/ui/common/drag/DragAnimationOperator;

    if-eqz p0, :cond_7

    invoke-interface {p0}, Lcom/honeyspace/ui/common/drag/DragAnimationOperator;->finish()V

    .line 31
    :cond_7
    check-cast v2, Lof/n2;

    .line 32
    invoke-virtual {v2, p1, p2}, Lof/n2;->s(Lcom/honeyspace/ui/common/drag/DropTarget;Lcom/honeyspace/ui/common/drag/DragInfo;)V

    return-void

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_4
        :pswitch_3
        :pswitch_0
        :pswitch_0
        :pswitch_2
        :pswitch_1
    .end packed-switch
.end method
