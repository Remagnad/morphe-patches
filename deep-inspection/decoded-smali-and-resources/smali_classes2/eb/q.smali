.class public final Leb/q;
.super Lkotlin/jvm/internal/k;
.source "SourceFile"

# interfaces
.implements Lum/a;


# instance fields
.field public final synthetic e:Leb/o0;


# direct methods
.method public constructor <init>(Leb/o0;)V
    .locals 0

    iput-object p1, p0, Leb/q;->e:Leb/o0;

    const/4 p1, 0x0

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/k;-><init>(I)V

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .locals 7

    iget-object p0, p0, Leb/q;->e:Leb/o0;

    invoke-virtual {p0}, Leb/o0;->p()Leb/w2;

    move-result-object v0

    invoke-virtual {v0}, Leb/w2;->i()Z

    move-result v0

    invoke-virtual {p0}, Leb/o0;->n()Lhb/i0;

    move-result-object v1

    invoke-virtual {v1}, Lhb/i0;->d0()Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "onDestroy opened: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v3, " "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {p0, v1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-virtual {p0}, Leb/o0;->n()Lhb/i0;

    move-result-object v1

    invoke-virtual {v1}, Lhb/i0;->L0()Z

    move-result v1

    const/4 v2, 0x1

    if-eqz v1, :cond_0

    invoke-virtual {p0}, Leb/o0;->q()Lcom/honeyspace/ui/honeypots/folder/viewmodel/FolderSharedViewModel;

    move-result-object v1

    invoke-virtual {v1}, Lcom/honeyspace/ui/honeypots/folder/viewmodel/FolderSharedViewModel;->c()V

    goto/16 :goto_5

    :cond_0
    if-eqz v0, :cond_8

    invoke-virtual {p0}, Leb/o0;->q()Lcom/honeyspace/ui/honeypots/folder/viewmodel/FolderSharedViewModel;

    move-result-object v1

    iget-object v3, v1, Lcom/honeyspace/ui/honeypots/folder/viewmodel/FolderSharedViewModel;->q:Lcom/honeyspace/sdk/database/field/DisplayType;

    iget-object v1, v1, Lcom/honeyspace/ui/honeypots/folder/viewmodel/FolderSharedViewModel;->k:Lcom/honeyspace/sdk/source/DeviceStatusSource;

    invoke-interface {v1}, Lcom/honeyspace/sdk/source/DeviceStatusSource;->getCurrentDisplay()Lcom/honeyspace/sdk/database/field/DisplayType;

    move-result-object v1

    const/4 v4, 0x0

    if-eq v3, v1, :cond_1

    move v1, v2

    goto :goto_0

    :cond_1
    move v1, v4

    :goto_0
    if-nez v1, :cond_7

    invoke-virtual {p0}, Leb/o0;->n()Lhb/i0;

    move-result-object v1

    invoke-virtual {v1}, Lhb/i0;->r0()Z

    move-result v3

    if-nez v3, :cond_3

    iget-object v1, v1, Lhb/i0;->H:Lcb/h;

    if-eqz v1, :cond_2

    iget-boolean v1, v1, Lcb/h;->r:Z

    if-nez v1, :cond_2

    move v1, v2

    goto :goto_1

    :cond_2
    move v1, v4

    :goto_1
    if-eqz v1, :cond_3

    move v1, v2

    goto :goto_2

    :cond_3
    move v1, v4

    :goto_2
    if-eqz v1, :cond_7

    invoke-virtual {p0}, Leb/o0;->n()Lhb/i0;

    move-result-object v1

    iget-boolean v1, v1, Lhb/i0;->d0:Z

    if-nez v1, :cond_4

    goto :goto_4

    :cond_4
    invoke-virtual {p0}, Leb/o0;->p()Leb/w2;

    move-result-object v1

    iget-object v1, v1, Leb/w2;->h:Leb/u1;

    if-eqz v1, :cond_8

    invoke-virtual {p0}, Leb/o0;->q()Lcom/honeyspace/ui/honeypots/folder/viewmodel/FolderSharedViewModel;

    move-result-object v3

    iget-boolean v5, v1, Leb/u1;->i:Z

    iput-boolean v5, v3, Lcom/honeyspace/ui/honeypots/folder/viewmodel/FolderSharedViewModel;->r:Z

    sget-object v5, Lcom/honeyspace/ui/common/util/InputMethodManagerHelper;->INSTANCE:Lcom/honeyspace/ui/common/util/InputMethodManagerHelper;

    invoke-virtual {p0}, Leb/o0;->getContext()Landroid/content/Context;

    move-result-object v6

    invoke-virtual {v5, v6}, Lcom/honeyspace/ui/common/util/InputMethodManagerHelper;->isKeyboardOpen(Landroid/content/Context;)Z

    move-result v5

    if-eqz v5, :cond_5

    invoke-interface {v1}, Leb/s1;->getTitleView()Landroid/widget/EditText;

    move-result-object v5

    if-eqz v5, :cond_5

    invoke-virtual {v5}, Landroid/widget/TextView;->getSelectionStart()I

    move-result v5

    goto :goto_3

    :cond_5
    const/4 v5, -0x1

    :goto_3
    iput v5, v3, Lcom/honeyspace/ui/honeypots/folder/viewmodel/FolderSharedViewModel;->s:I

    invoke-interface {v1}, Leb/s1;->getOpenFolderFRView()Lcom/honeyspace/ui/honeypots/folder/presentation/OpenFolderFRView;

    move-result-object v5

    if-eqz v5, :cond_6

    invoke-virtual {v5}, Lcom/honeyspace/ui/common/FastRecyclerView;->getCurrentPage()I

    move-result v4

    :cond_6
    iput v4, v3, Lcom/honeyspace/ui/honeypots/folder/viewmodel/FolderSharedViewModel;->o:I

    invoke-interface {v1}, Leb/s1;->g()Ljava/lang/Boolean;

    move-result-object v1

    sget-object v4, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-static {v1, v4}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    iput-boolean v1, v3, Lcom/honeyspace/ui/honeypots/folder/viewmodel/FolderSharedViewModel;->t:Z

    goto :goto_5

    :cond_7
    :goto_4
    invoke-virtual {p0}, Leb/o0;->q()Lcom/honeyspace/ui/honeypots/folder/viewmodel/FolderSharedViewModel;

    move-result-object v1

    invoke-virtual {v1}, Lcom/honeyspace/ui/honeypots/folder/viewmodel/FolderSharedViewModel;->c()V

    :cond_8
    :goto_5
    invoke-virtual {p0}, Leb/o0;->p()Leb/w2;

    move-result-object v1

    invoke-virtual {v1}, Leb/w2;->g()V

    invoke-static {p0}, Leb/o0;->b(Leb/o0;)V

    if-eqz v0, :cond_9

    invoke-virtual {p0}, Leb/o0;->g()V

    :cond_9
    invoke-virtual {p0}, Leb/o0;->q()Lcom/honeyspace/ui/honeypots/folder/viewmodel/FolderSharedViewModel;

    move-result-object v0

    iget v0, v0, Lcom/honeyspace/ui/honeypots/folder/viewmodel/FolderSharedViewModel;->z:I

    invoke-virtual {p0}, Leb/o0;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/res/Configuration;->hashCode()I

    move-result v1

    if-ne v0, v1, :cond_a

    invoke-virtual {p0}, Leb/o0;->q()Lcom/honeyspace/ui/honeypots/folder/viewmodel/FolderSharedViewModel;

    move-result-object v0

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getHoneyData()Lcom/honeyspace/sdk/HoneyData;

    move-result-object p0

    invoke-virtual {p0}, Lcom/honeyspace/sdk/HoneyData;->getId()I

    move-result p0

    invoke-virtual {v0, p0}, Lcom/honeyspace/ui/honeypots/folder/viewmodel/FolderSharedViewModel;->g(I)V

    goto :goto_6

    :cond_a
    invoke-virtual {p0}, Leb/o0;->n()Lhb/i0;

    move-result-object v0

    iget v0, v0, Lhb/i0;->P:I

    if-eqz v0, :cond_b

    invoke-virtual {p0}, Leb/o0;->n()Lhb/i0;

    move-result-object v0

    iget v0, v0, Lhb/i0;->P:I

    if-ne v0, v2, :cond_c

    :cond_b
    iget-object v0, p0, Leb/o0;->n:Lbb/g;

    if-eqz v0, :cond_c

    iget-object v0, v0, Lbb/g;->e:Lcom/honeyspace/ui/common/iconview/FolderIconView;

    if-eqz v0, :cond_c

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/iconview/IconView;->getIcon()Landroid/graphics/drawable/Drawable;

    move-result-object v0

    if-eqz v0, :cond_c

    invoke-virtual {p0}, Leb/o0;->r()Lcom/honeyspace/ui/honeypots/folder/viewmodel/SpaceSharedViewModel;

    move-result-object v1

    iget-object v1, v1, Lcom/honeyspace/ui/honeypots/folder/viewmodel/SpaceSharedViewModel;->e:Ljava/util/LinkedHashMap;

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getHoneyData()Lcom/honeyspace/sdk/HoneyData;

    move-result-object v2

    invoke-virtual {v2}, Lcom/honeyspace/sdk/HoneyData;->getId()I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v1, v2, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/graphics/drawable/Drawable;

    :cond_c
    sget-object v0, Lcom/honeyspace/common/Rune;->Companion:Lcom/honeyspace/common/Rune$Companion;

    invoke-virtual {v0}, Lcom/honeyspace/common/Rune$Companion;->getSUPPORT_FOLDER_LOCK()Z

    move-result v0

    if-eqz v0, :cond_d

    invoke-virtual {p0}, Leb/o0;->n()Lhb/i0;

    move-result-object v0

    iget-boolean v0, v0, Lhb/i0;->k0:Z

    if-eqz v0, :cond_d

    invoke-virtual {p0}, Leb/o0;->q()Lcom/honeyspace/ui/honeypots/folder/viewmodel/FolderSharedViewModel;

    move-result-object v0

    invoke-virtual {p0}, Leb/o0;->n()Lhb/i0;

    move-result-object p0

    iget p0, p0, Lhb/i0;->i:I

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    sget-object v1, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    iget-object v0, v0, Lcom/honeyspace/ui/honeypots/folder/viewmodel/FolderSharedViewModel;->x:Ljava/util/LinkedHashMap;

    invoke-interface {v0, p0, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_d
    :goto_6
    sget-object p0, Lmm/n;->a:Lmm/n;

    return-object p0
.end method
