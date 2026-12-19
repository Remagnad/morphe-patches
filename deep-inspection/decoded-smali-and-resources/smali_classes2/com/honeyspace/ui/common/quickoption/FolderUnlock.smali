.class public final Lcom/honeyspace/ui/common/quickoption/FolderUnlock;
.super Lcom/honeyspace/ui/common/quickoption/GlobalOption;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/honeyspace/ui/common/quickoption/FolderUnlock$Companion;
    }
.end annotation


# static fields
.field public static final Companion:Lcom/honeyspace/ui/common/quickoption/FolderUnlock$Companion;

.field private static final FOLDER_UNLOCK:Lcom/honeyspace/ui/common/quickoption/GlobalOption$Factory;

.field private static final SA_LOGGING_DETAIL_VALUE:Ljava/lang/String; = "10"


# direct methods
.method public static constructor <clinit>()V
    .locals 2

    new-instance v0, Lcom/honeyspace/ui/common/quickoption/FolderUnlock$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/honeyspace/ui/common/quickoption/FolderUnlock$Companion;-><init>(Lkotlin/jvm/internal/f;)V

    sput-object v0, Lcom/honeyspace/ui/common/quickoption/FolderUnlock;->Companion:Lcom/honeyspace/ui/common/quickoption/FolderUnlock$Companion;

    new-instance v0, Lcom/honeyspace/ui/common/quickoption/FolderUnlock$Companion$FOLDER_UNLOCK$1;

    invoke-direct {v0}, Lcom/honeyspace/ui/common/quickoption/FolderUnlock$Companion$FOLDER_UNLOCK$1;-><init>()V

    sput-object v0, Lcom/honeyspace/ui/common/quickoption/FolderUnlock;->FOLDER_UNLOCK:Lcom/honeyspace/ui/common/quickoption/GlobalOption$Factory;

    return-void
.end method

.method private constructor <init>(Landroid/content/Context;Lcom/honeyspace/sdk/quickoption/PopupAnchorInfo;Lcom/honeyspace/ui/common/entity/HoneyPot;)V
    .locals 6

    .line 2
    sget v1, Lcom/honeyspace/ui/common/R$drawable;->quick_ic_unlock:I

    .line 3
    sget v2, Lcom/honeyspace/ui/common/R$string;->unlock:I

    move-object v0, p0

    move-object v3, p2

    move-object v4, p1

    move-object v5, p3

    .line 4
    invoke-direct/range {v0 .. v5}, Lcom/honeyspace/ui/common/quickoption/GlobalOption;-><init>(IILcom/honeyspace/sdk/quickoption/PopupAnchorInfo;Landroid/content/Context;Lcom/honeyspace/ui/common/entity/HoneyPot;)V

    return-void
.end method

.method public synthetic constructor <init>(Landroid/content/Context;Lcom/honeyspace/sdk/quickoption/PopupAnchorInfo;Lcom/honeyspace/ui/common/entity/HoneyPot;Lkotlin/jvm/internal/f;)V
    .locals 0

    .line 1
    invoke-direct {p0, p1, p2, p3}, Lcom/honeyspace/ui/common/quickoption/FolderUnlock;-><init>(Landroid/content/Context;Lcom/honeyspace/sdk/quickoption/PopupAnchorInfo;Lcom/honeyspace/ui/common/entity/HoneyPot;)V

    return-void
.end method

.method public static final synthetic access$getFOLDER_UNLOCK$cp()Lcom/honeyspace/ui/common/quickoption/GlobalOption$Factory;
    .locals 1

    sget-object v0, Lcom/honeyspace/ui/common/quickoption/FolderUnlock;->FOLDER_UNLOCK:Lcom/honeyspace/ui/common/quickoption/GlobalOption$Factory;

    return-object v0
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 6

    const-string v0, "view"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "10"

    invoke-virtual {p0, v0}, Lcom/honeyspace/ui/common/quickoption/GlobalOption;->setSaLoggingDetail(Ljava/lang/String;)V

    invoke-super {p0, p1}, Lcom/honeyspace/ui/common/quickoption/GlobalOption;->onClick(Landroid/view/View;)V

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/quickoption/GlobalOption;->getClose()Lum/a;

    move-result-object p1

    invoke-interface {p1}, Lum/a;->invoke()Ljava/lang/Object;

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/quickoption/GlobalOption;->getHoneyPot()Lcom/honeyspace/ui/common/entity/HoneyPot;

    move-result-object p1

    invoke-virtual {p1}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getHoneyPotScope()Lkotlinx/coroutines/CoroutineScope;

    move-result-object v0

    const/4 v1, 0x0

    const/4 v2, 0x0

    new-instance v3, Lcom/honeyspace/ui/common/quickoption/FolderUnlock$onClick$1;

    const/4 p1, 0x0

    invoke-direct {v3, p0, p1}, Lcom/honeyspace/ui/common/quickoption/FolderUnlock$onClick$1;-><init>(Lcom/honeyspace/ui/common/quickoption/FolderUnlock;Lkotlin/coroutines/Continuation;)V

    const/4 v4, 0x3

    const/4 v5, 0x0

    invoke-static/range {v0 .. v5}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    return-void
.end method
