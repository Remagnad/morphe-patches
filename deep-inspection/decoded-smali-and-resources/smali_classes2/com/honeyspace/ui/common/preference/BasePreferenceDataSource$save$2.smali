.class final Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource$save$2;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "SourceFile"

# interfaces
.implements Lum/e;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource;->save$suspendImpl(Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource;Ljava/lang/String;Ljava/lang/Object;Lcom/honeyspace/sdk/database/field/DisplayType;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lkotlin/coroutines/jvm/internal/SuspendLambda;",
        "Lum/e;"
    }
.end annotation

.annotation runtime Lkotlin/coroutines/jvm/internal/DebugMetadata;
    c = "com.honeyspace.ui.common.preference.BasePreferenceDataSource$save$2"
    f = "BasePreferenceDataSource.kt"
    i = {}
    l = {}
    m = "invokeSuspend"
    n = {}
    s = {}
.end annotation


# instance fields
.field final synthetic $displayType:Lcom/honeyspace/sdk/database/field/DisplayType;

.field final synthetic $key:Ljava/lang/String;

.field final synthetic $value:Ljava/lang/Object;

.field synthetic L$0:Ljava/lang/Object;

.field label:I

.field final synthetic this$0:Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource;


# direct methods
.method public constructor <init>(Ljava/lang/String;Ljava/lang/Object;Lcom/honeyspace/sdk/database/field/DisplayType;Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource;Lkotlin/coroutines/Continuation;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            "Lcom/honeyspace/sdk/database/field/DisplayType;",
            "Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource$save$2;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource$save$2;->$key:Ljava/lang/String;

    iput-object p2, p0, Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource$save$2;->$value:Ljava/lang/Object;

    iput-object p3, p0, Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource$save$2;->$displayType:Lcom/honeyspace/sdk/database/field/DisplayType;

    iput-object p4, p0, Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource$save$2;->this$0:Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p5}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Object;",
            "Lkotlin/coroutines/Continuation<",
            "*>;)",
            "Lkotlin/coroutines/Continuation<",
            "Lmm/n;",
            ">;"
        }
    .end annotation

    new-instance v6, Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource$save$2;

    iget-object v1, p0, Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource$save$2;->$key:Ljava/lang/String;

    iget-object v2, p0, Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource$save$2;->$value:Ljava/lang/Object;

    iget-object v3, p0, Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource$save$2;->$displayType:Lcom/honeyspace/sdk/database/field/DisplayType;

    iget-object v4, p0, Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource$save$2;->this$0:Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource;

    move-object v0, v6

    move-object v5, p2

    invoke-direct/range {v0 .. v5}, Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource$save$2;-><init>(Ljava/lang/String;Ljava/lang/Object;Lcom/honeyspace/sdk/database/field/DisplayType;Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource;Lkotlin/coroutines/Continuation;)V

    iput-object p1, v6, Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource$save$2;->L$0:Ljava/lang/Object;

    return-object v6
.end method

.method public final invoke(Lj1/a;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lj1/a;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lmm/n;",
            ">;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    .line 1
    invoke-virtual {p0, p1, p2}, Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource$save$2;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource$save$2;

    sget-object p1, Lmm/n;->a:Lmm/n;

    invoke-virtual {p0, p1}, Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource$save$2;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 2
    check-cast p1, Lj1/a;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource$save$2;->invoke(Lj1/a;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 18

    move-object/from16 v0, p0

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    iget v1, v0, Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource$save$2;->label:I

    if-nez v1, :cond_20

    invoke-static/range {p1 .. p1}, Luh/a;->l0(Ljava/lang/Object;)V

    iget-object v1, v0, Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource$save$2;->L$0:Ljava/lang/Object;

    check-cast v1, Lj1/a;

    iget-object v2, v0, Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource$save$2;->$key:Ljava/lang/String;

    iget-object v3, v0, Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource$save$2;->$value:Ljava/lang/Object;

    iget-object v4, v0, Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource$save$2;->$displayType:Lcom/honeyspace/sdk/database/field/DisplayType;

    new-instance v5, Ljava/lang/StringBuilder;

    const-string v6, "[save] preference "

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ", "

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v2, " - "

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v3, "BasePreferenceDataSource"

    invoke-static {v3, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    iget-object v2, v0, Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource$save$2;->$key:Ljava/lang/String;

    iget-object v4, v0, Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource$save$2;->$displayType:Lcom/honeyspace/sdk/database/field/DisplayType;

    sget-object v5, Lcom/honeyspace/sdk/database/field/DisplayType;->COVER:Lcom/honeyspace/sdk/database/field/DisplayType;

    const-string v6, "Folder.Grid"

    const-string v7, "Workspace.Hotseat.Count"

    const-string v8, "Apps.CellY"

    const-string v9, "Apps.CellX"

    const-string v10, "Workspace.CellY"

    const-string v11, "Workspace.CellX"

    if-ne v4, v5, :cond_2

    invoke-virtual {v2}, Ljava/lang/String;->hashCode()I

    move-result v4

    sparse-switch v4, :sswitch_data_0

    goto :goto_1

    :sswitch_0
    invoke-virtual {v2, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_0

    goto :goto_1

    :sswitch_1
    invoke-virtual {v2, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1

    goto :goto_0

    :sswitch_2
    invoke-virtual {v2, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_0

    goto :goto_1

    :sswitch_3
    invoke-virtual {v2, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_0

    goto :goto_1

    :sswitch_4
    invoke-virtual {v2, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_0

    goto :goto_1

    :sswitch_5
    invoke-virtual {v2, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_0

    goto :goto_1

    :cond_0
    :goto_0
    iget-object v2, v0, Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource$save$2;->$key:Ljava/lang/String;

    const-string v4, "front_"

    invoke-static {v4, v2}, Landroid/support/v4/media/e;->q(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    goto :goto_2

    :cond_1
    :goto_1
    iget-object v2, v0, Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource$save$2;->$key:Ljava/lang/String;

    :cond_2
    :goto_2
    invoke-virtual {v2}, Ljava/lang/String;->hashCode()I

    move-result v4

    sget-object v5, Lmm/n;->a:Lmm/n;

    const-string v12, "front_Apps.CellY"

    const-string v13, "front_Apps.CellX"

    const-string v14, "front_Workspace.CellY"

    const-string v15, "front_Workspace.CellX"

    sparse-switch v4, :sswitch_data_1

    :cond_3
    :goto_3
    move-object/from16 p1, v7

    move-object/from16 v17, v11

    goto/16 :goto_7

    :sswitch_6
    invoke-virtual {v2, v12}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_4

    goto :goto_3

    :sswitch_7
    invoke-virtual {v2, v13}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_4

    goto :goto_3

    :sswitch_8
    invoke-virtual {v2, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_4

    goto :goto_3

    :sswitch_9
    invoke-virtual {v2, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_3

    goto :goto_4

    :sswitch_a
    invoke-virtual {v2, v14}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_4

    goto :goto_3

    :sswitch_b
    invoke-virtual {v2, v15}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_4

    goto :goto_3

    :sswitch_c
    invoke-virtual {v2, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_4

    goto :goto_3

    :sswitch_d
    invoke-virtual {v2, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_4

    goto :goto_3

    :cond_4
    :goto_4
    iget-object v4, v0, Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource$save$2;->$value:Ljava/lang/Object;

    move-object/from16 p1, v7

    instance-of v7, v4, Ljava/lang/Integer;

    const/16 v16, 0x0

    if-eqz v7, :cond_5

    move-object v7, v4

    check-cast v7, Ljava/lang/Integer;

    goto :goto_5

    :cond_5
    move-object/from16 v7, v16

    :goto_5
    if-eqz v7, :cond_7

    invoke-virtual {v7}, Ljava/lang/Number;->intValue()I

    move-object v7, v4

    check-cast v7, Ljava/lang/Number;

    invoke-virtual {v7}, Ljava/lang/Number;->intValue()I

    move-result v7

    move-object/from16 v17, v11

    const/4 v11, 0x3

    if-ge v7, v11, :cond_6

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "[Err] check grid value : "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, " : "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v3, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-object v5

    :cond_6
    move-object/from16 v16, v5

    goto :goto_6

    :cond_7
    move-object/from16 v17, v11

    :goto_6
    if-nez v16, :cond_8

    return-object v5

    :cond_8
    :goto_7
    invoke-virtual {v2}, Ljava/lang/String;->hashCode()I

    move-result v4

    const-string v7, "null cannot be cast to non-null type kotlin.String"

    const-string v11, "null cannot be cast to non-null type kotlin.Int"

    sparse-switch v4, :sswitch_data_2

    goto/16 :goto_8

    :sswitch_e
    const-string v4, "pref_default_home_page"

    invoke-virtual {v2, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_9

    goto/16 :goto_8

    :cond_9
    invoke-static {}, Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource;->access$getDEFAULT_HOME_PAGE$cp()Lj1/d;

    move-result-object v2

    iget-object v3, v0, Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource$save$2;->$value:Ljava/lang/Object;

    invoke-static {v3, v11}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v3, Ljava/lang/Integer;

    invoke-virtual {v1, v2, v3}, Lj1/a;->d(Lj1/d;Ljava/lang/Object;)V

    iget-object v1, v0, Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource$save$2;->this$0:Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource;

    invoke-static {v1}, Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource;->access$get_defaultHomePage$p(Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource;)Lkotlinx/coroutines/flow/MutableStateFlow;

    move-result-object v1

    iget-object v0, v0, Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource$save$2;->$value:Ljava/lang/Object;

    invoke-interface {v1, v0}, Lkotlinx/coroutines/flow/MutableStateFlow;->setValue(Ljava/lang/Object;)V

    goto/16 :goto_9

    :sswitch_f
    invoke-virtual {v2, v12}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_a

    goto/16 :goto_8

    :cond_a
    invoke-static {}, Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource;->access$getFRONT_APPLIST_CELLY$cp()Lj1/d;

    move-result-object v2

    iget-object v3, v0, Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource$save$2;->$value:Ljava/lang/Object;

    invoke-static {v3, v11}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v3, Ljava/lang/Integer;

    invoke-virtual {v1, v2, v3}, Lj1/a;->d(Lj1/d;Ljava/lang/Object;)V

    iget-object v1, v0, Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource$save$2;->this$0:Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource;

    invoke-static {v1}, Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource;->access$get_applistCellYForCover$p(Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource;)Lkotlinx/coroutines/flow/MutableStateFlow;

    move-result-object v1

    if-nez v1, :cond_b

    goto/16 :goto_9

    :cond_b
    iget-object v0, v0, Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource$save$2;->$value:Ljava/lang/Object;

    invoke-interface {v1, v0}, Lkotlinx/coroutines/flow/MutableStateFlow;->setValue(Ljava/lang/Object;)V

    goto/16 :goto_9

    :sswitch_10
    invoke-virtual {v2, v13}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_c

    goto/16 :goto_8

    :cond_c
    invoke-static {}, Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource;->access$getFRONT_APPLIST_CELLX$cp()Lj1/d;

    move-result-object v2

    iget-object v3, v0, Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource$save$2;->$value:Ljava/lang/Object;

    invoke-static {v3, v11}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v3, Ljava/lang/Integer;

    invoke-virtual {v1, v2, v3}, Lj1/a;->d(Lj1/d;Ljava/lang/Object;)V

    iget-object v1, v0, Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource$save$2;->this$0:Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource;

    invoke-static {v1}, Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource;->access$get_applistCellXForCover$p(Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource;)Lkotlinx/coroutines/flow/MutableStateFlow;

    move-result-object v1

    if-nez v1, :cond_d

    goto/16 :goto_9

    :cond_d
    iget-object v0, v0, Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource$save$2;->$value:Ljava/lang/Object;

    invoke-interface {v1, v0}, Lkotlinx/coroutines/flow/MutableStateFlow;->setValue(Ljava/lang/Object;)V

    goto/16 :goto_9

    :sswitch_11
    invoke-virtual {v2, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_e

    goto/16 :goto_8

    :cond_e
    invoke-static {}, Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource;->access$getAPPLIST_CELLY$cp()Lj1/d;

    move-result-object v2

    iget-object v3, v0, Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource$save$2;->$value:Ljava/lang/Object;

    invoke-static {v3, v11}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v3, Ljava/lang/Integer;

    invoke-virtual {v1, v2, v3}, Lj1/a;->d(Lj1/d;Ljava/lang/Object;)V

    iget-object v1, v0, Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource$save$2;->this$0:Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource;

    invoke-static {v1}, Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource;->access$get_applistCellY$p(Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource;)Lkotlinx/coroutines/flow/MutableStateFlow;

    move-result-object v1

    iget-object v0, v0, Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource$save$2;->$value:Ljava/lang/Object;

    invoke-interface {v1, v0}, Lkotlinx/coroutines/flow/MutableStateFlow;->setValue(Ljava/lang/Object;)V

    goto/16 :goto_9

    :sswitch_12
    invoke-virtual {v2, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_f

    goto/16 :goto_8

    :cond_f
    invoke-static {}, Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource;->access$getAPPLIST_CELLX$cp()Lj1/d;

    move-result-object v2

    iget-object v3, v0, Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource$save$2;->$value:Ljava/lang/Object;

    invoke-static {v3, v11}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v3, Ljava/lang/Integer;

    invoke-virtual {v1, v2, v3}, Lj1/a;->d(Lj1/d;Ljava/lang/Object;)V

    iget-object v1, v0, Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource$save$2;->this$0:Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource;

    invoke-static {v1}, Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource;->access$get_applistCellX$p(Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource;)Lkotlinx/coroutines/flow/MutableStateFlow;

    move-result-object v1

    iget-object v0, v0, Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource$save$2;->$value:Ljava/lang/Object;

    invoke-interface {v1, v0}, Lkotlinx/coroutines/flow/MutableStateFlow;->setValue(Ljava/lang/Object;)V

    goto/16 :goto_9

    :sswitch_13
    invoke-virtual {v2, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_10

    goto/16 :goto_8

    :cond_10
    invoke-static {}, Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource;->access$getFOLDER_GRID$cp()Lj1/d;

    move-result-object v2

    iget-object v3, v0, Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource$save$2;->$value:Ljava/lang/Object;

    invoke-static {v3, v7}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v3, Ljava/lang/String;

    invoke-virtual {v1, v2, v3}, Lj1/a;->d(Lj1/d;Ljava/lang/Object;)V

    iget-object v1, v0, Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource$save$2;->this$0:Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource;

    invoke-static {v1}, Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource;->access$get_folderGrid$p(Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource;)Lkotlinx/coroutines/flow/MutableStateFlow;

    move-result-object v1

    iget-object v2, v0, Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource$save$2;->this$0:Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource;

    iget-object v0, v0, Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource$save$2;->$value:Ljava/lang/Object;

    check-cast v0, Ljava/lang/String;

    invoke-static {v2, v0}, Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource;->access$toPoint(Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource;Ljava/lang/String;)Landroid/graphics/Point;

    move-result-object v0

    invoke-interface {v1, v0}, Lkotlinx/coroutines/flow/MutableStateFlow;->setValue(Ljava/lang/Object;)V

    goto/16 :goto_9

    :sswitch_14
    const-string v4, "pref_apps_button_setting"

    invoke-virtual {v2, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_11

    goto/16 :goto_8

    :cond_11
    invoke-static {}, Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource;->access$getAPPS_BUTTON_SETTING$cp()Lj1/d;

    move-result-object v2

    iget-object v3, v0, Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource$save$2;->$value:Ljava/lang/Object;

    const-string v4, "null cannot be cast to non-null type kotlin.Boolean"

    invoke-static {v3, v4}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v3, Ljava/lang/Boolean;

    invoke-virtual {v1, v2, v3}, Lj1/a;->d(Lj1/d;Ljava/lang/Object;)V

    iget-object v1, v0, Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource$save$2;->this$0:Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource;

    invoke-static {v1}, Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource;->access$get_appsButton$p(Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource;)Lkotlinx/coroutines/flow/MutableStateFlow;

    move-result-object v1

    iget-object v0, v0, Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource$save$2;->$value:Ljava/lang/Object;

    invoke-interface {v1, v0}, Lkotlinx/coroutines/flow/MutableStateFlow;->setValue(Ljava/lang/Object;)V

    goto/16 :goto_9

    :sswitch_15
    invoke-virtual {v2, v14}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_12

    goto/16 :goto_8

    :cond_12
    invoke-static {}, Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource;->access$getFRONT_WORKSPACE_CELLY$cp()Lj1/d;

    move-result-object v2

    iget-object v3, v0, Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource$save$2;->$value:Ljava/lang/Object;

    invoke-static {v3, v11}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v3, Ljava/lang/Integer;

    invoke-virtual {v1, v2, v3}, Lj1/a;->d(Lj1/d;Ljava/lang/Object;)V

    iget-object v1, v0, Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource$save$2;->this$0:Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource;

    invoke-static {v1}, Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource;->access$get_workspaceCellYForCover$p(Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource;)Lkotlinx/coroutines/flow/MutableStateFlow;

    move-result-object v1

    if-nez v1, :cond_13

    goto/16 :goto_9

    :cond_13
    iget-object v0, v0, Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource$save$2;->$value:Ljava/lang/Object;

    invoke-interface {v1, v0}, Lkotlinx/coroutines/flow/MutableStateFlow;->setValue(Ljava/lang/Object;)V

    goto/16 :goto_9

    :sswitch_16
    invoke-virtual {v2, v15}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_14

    goto/16 :goto_8

    :cond_14
    invoke-static {}, Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource;->access$getFRONT_WORKSPACE_CELLX$cp()Lj1/d;

    move-result-object v2

    iget-object v3, v0, Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource$save$2;->$value:Ljava/lang/Object;

    invoke-static {v3, v11}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v3, Ljava/lang/Integer;

    invoke-virtual {v1, v2, v3}, Lj1/a;->d(Lj1/d;Ljava/lang/Object;)V

    iget-object v1, v0, Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource$save$2;->this$0:Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource;

    invoke-static {v1}, Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource;->access$get_workspaceCellXForCover$p(Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource;)Lkotlinx/coroutines/flow/MutableStateFlow;

    move-result-object v1

    if-nez v1, :cond_15

    goto/16 :goto_9

    :cond_15
    iget-object v0, v0, Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource$save$2;->$value:Ljava/lang/Object;

    invoke-interface {v1, v0}, Lkotlinx/coroutines/flow/MutableStateFlow;->setValue(Ljava/lang/Object;)V

    goto/16 :goto_9

    :sswitch_17
    invoke-virtual {v2, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_16

    goto/16 :goto_8

    :cond_16
    invoke-static {}, Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource;->access$getWORKSPACE_CELLY$cp()Lj1/d;

    move-result-object v2

    iget-object v3, v0, Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource$save$2;->$value:Ljava/lang/Object;

    invoke-static {v3, v11}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v3, Ljava/lang/Integer;

    invoke-virtual {v1, v2, v3}, Lj1/a;->d(Lj1/d;Ljava/lang/Object;)V

    iget-object v1, v0, Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource$save$2;->this$0:Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource;

    invoke-static {v1}, Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource;->access$get_workspaceCellY$p(Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource;)Lkotlinx/coroutines/flow/MutableStateFlow;

    move-result-object v1

    iget-object v0, v0, Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource$save$2;->$value:Ljava/lang/Object;

    invoke-interface {v1, v0}, Lkotlinx/coroutines/flow/MutableStateFlow;->setValue(Ljava/lang/Object;)V

    goto/16 :goto_9

    :sswitch_18
    move-object/from16 v4, v17

    invoke-virtual {v2, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_17

    goto/16 :goto_8

    :cond_17
    invoke-static {}, Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource;->access$getWORKSPACE_CELLX$cp()Lj1/d;

    move-result-object v2

    iget-object v3, v0, Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource$save$2;->$value:Ljava/lang/Object;

    invoke-static {v3, v11}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v3, Ljava/lang/Integer;

    invoke-virtual {v1, v2, v3}, Lj1/a;->d(Lj1/d;Ljava/lang/Object;)V

    iget-object v1, v0, Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource$save$2;->this$0:Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource;

    invoke-static {v1}, Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource;->access$get_workspaceCellX$p(Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource;)Lkotlinx/coroutines/flow/MutableStateFlow;

    move-result-object v1

    iget-object v0, v0, Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource$save$2;->$value:Ljava/lang/Object;

    invoke-interface {v1, v0}, Lkotlinx/coroutines/flow/MutableStateFlow;->setValue(Ljava/lang/Object;)V

    goto/16 :goto_9

    :sswitch_19
    move-object/from16 v4, p1

    invoke-virtual {v2, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_18

    goto/16 :goto_8

    :cond_18
    invoke-static {}, Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource;->access$getWORKSPACE_HOTSEAT_COUNT$cp()Lj1/d;

    move-result-object v2

    iget-object v3, v0, Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource$save$2;->$value:Ljava/lang/Object;

    invoke-static {v3, v11}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v3, Ljava/lang/Integer;

    invoke-virtual {v1, v2, v3}, Lj1/a;->d(Lj1/d;Ljava/lang/Object;)V

    iget-object v1, v0, Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource$save$2;->this$0:Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource;

    invoke-static {v1}, Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource;->access$get_hotseatCount$p(Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource;)Lkotlinx/coroutines/flow/MutableStateFlow;

    move-result-object v1

    iget-object v0, v0, Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource$save$2;->$value:Ljava/lang/Object;

    invoke-interface {v1, v0}, Lkotlinx/coroutines/flow/MutableStateFlow;->setValue(Ljava/lang/Object;)V

    goto/16 :goto_9

    :sswitch_1a
    const-string v4, "front_Folder.Grid"

    invoke-virtual {v2, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_19

    goto/16 :goto_8

    :cond_19
    invoke-static {}, Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource;->access$getFRONT_FOLDER_GRID$cp()Lj1/d;

    move-result-object v2

    iget-object v3, v0, Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource$save$2;->$value:Ljava/lang/Object;

    invoke-static {v3, v7}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v3, Ljava/lang/String;

    invoke-virtual {v1, v2, v3}, Lj1/a;->d(Lj1/d;Ljava/lang/Object;)V

    iget-object v1, v0, Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource$save$2;->this$0:Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource;

    invoke-static {v1}, Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource;->access$get_folderGridForCover$p(Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource;)Lkotlinx/coroutines/flow/MutableStateFlow;

    move-result-object v1

    if-nez v1, :cond_1a

    goto/16 :goto_9

    :cond_1a
    iget-object v2, v0, Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource$save$2;->this$0:Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource;

    iget-object v0, v0, Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource$save$2;->$value:Ljava/lang/Object;

    check-cast v0, Ljava/lang/String;

    invoke-static {v2, v0}, Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource;->access$toPoint(Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource;Ljava/lang/String;)Landroid/graphics/Point;

    move-result-object v0

    invoke-interface {v1, v0}, Lkotlinx/coroutines/flow/MutableStateFlow;->setValue(Ljava/lang/Object;)V

    goto/16 :goto_9

    :sswitch_1b
    const-string v4, "pref_default_cover_home_page"

    invoke-virtual {v2, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_1b

    goto :goto_8

    :cond_1b
    invoke-static {}, Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource;->access$getDEFAULT_COVER_HOME_PAGE$cp()Lj1/d;

    move-result-object v2

    iget-object v3, v0, Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource$save$2;->$value:Ljava/lang/Object;

    invoke-static {v3, v11}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v3, Ljava/lang/Integer;

    invoke-virtual {v1, v2, v3}, Lj1/a;->d(Lj1/d;Ljava/lang/Object;)V

    iget-object v1, v0, Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource$save$2;->this$0:Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource;

    invoke-static {v1}, Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource;->access$get_defaultCoverHomePage$p(Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource;)Lkotlinx/coroutines/flow/MutableStateFlow;

    move-result-object v1

    if-nez v1, :cond_1c

    goto :goto_9

    :cond_1c
    iget-object v0, v0, Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource$save$2;->$value:Ljava/lang/Object;

    invoke-interface {v1, v0}, Lkotlinx/coroutines/flow/MutableStateFlow;->setValue(Ljava/lang/Object;)V

    goto :goto_9

    :sswitch_1c
    const-string v4, "front_Workspace.Hotseat.Count"

    invoke-virtual {v2, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_1d

    goto :goto_8

    :cond_1d
    invoke-static {}, Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource;->access$getFRONT_WORKSPACE_HOTSEAT_COUNT$cp()Lj1/d;

    move-result-object v2

    iget-object v3, v0, Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource$save$2;->$value:Ljava/lang/Object;

    invoke-static {v3, v11}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v3, Ljava/lang/Integer;

    invoke-virtual {v1, v2, v3}, Lj1/a;->d(Lj1/d;Ljava/lang/Object;)V

    iget-object v1, v0, Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource$save$2;->this$0:Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource;

    invoke-static {v1}, Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource;->access$get_hotseatCountForCover$p(Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource;)Lkotlinx/coroutines/flow/MutableStateFlow;

    move-result-object v1

    if-nez v1, :cond_1e

    goto :goto_9

    :cond_1e
    iget-object v0, v0, Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource$save$2;->$value:Ljava/lang/Object;

    invoke-interface {v1, v0}, Lkotlinx/coroutines/flow/MutableStateFlow;->setValue(Ljava/lang/Object;)V

    goto :goto_9

    :sswitch_1d
    const-string v4, "AppsStage.ViewType"

    invoke-virtual {v2, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_1f

    goto :goto_8

    :cond_1f
    invoke-static {}, Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource;->access$getAPPLIST_VIEW_TYPE$cp()Lj1/d;

    move-result-object v2

    iget-object v3, v0, Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource$save$2;->$value:Ljava/lang/Object;

    invoke-static {v3, v7}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v3, Ljava/lang/String;

    invoke-virtual {v1, v2, v3}, Lj1/a;->d(Lj1/d;Ljava/lang/Object;)V

    iget-object v1, v0, Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource$save$2;->this$0:Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource;

    invoke-static {v1}, Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource;->access$get_applistSortType$p(Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource;)Lkotlinx/coroutines/flow/MutableStateFlow;

    move-result-object v1

    iget-object v0, v0, Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource$save$2;->$value:Ljava/lang/Object;

    invoke-interface {v1, v0}, Lkotlinx/coroutines/flow/MutableStateFlow;->setValue(Ljava/lang/Object;)V

    goto :goto_9

    :goto_8
    iget-object v0, v0, Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource$save$2;->$key:Ljava/lang/String;

    const-string v1, "[save] not support key : "

    invoke-static {v1, v0, v3}, Landroid/support/v4/media/e;->y(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    :goto_9
    return-object v5

    :cond_20
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    nop

    :sswitch_data_0
    .sparse-switch
        -0xa51de06 -> :sswitch_5
        0x3468c05d -> :sswitch_4
        0x3468c05e -> :sswitch_3
        0x673d58c6 -> :sswitch_2
        0x6ce528ba -> :sswitch_1
        0x6ce528bb -> :sswitch_0
    .end sparse-switch

    :sswitch_data_1
    .sparse-switch
        0x3468c05d -> :sswitch_d
        0x3468c05e -> :sswitch_c
        0x45158247 -> :sswitch_b
        0x45158248 -> :sswitch_a
        0x6ce528ba -> :sswitch_9
        0x6ce528bb -> :sswitch_8
        0x798d5c90 -> :sswitch_7
        0x798d5c91 -> :sswitch_6
    .end sparse-switch

    :sswitch_data_2
    .sparse-switch
        -0x4e40683f -> :sswitch_1d
        -0x4768a61c -> :sswitch_1c
        -0x122098b3 -> :sswitch_1b
        -0x10646050 -> :sswitch_1a
        -0xa51de06 -> :sswitch_19
        0x3468c05d -> :sswitch_18
        0x3468c05e -> :sswitch_17
        0x45158247 -> :sswitch_16
        0x45158248 -> :sswitch_15
        0x4d457b94 -> :sswitch_14
        0x673d58c6 -> :sswitch_13
        0x6ce528ba -> :sswitch_12
        0x6ce528bb -> :sswitch_11
        0x798d5c90 -> :sswitch_10
        0x798d5c91 -> :sswitch_f
        0x7ed07655 -> :sswitch_e
    .end sparse-switch
.end method
