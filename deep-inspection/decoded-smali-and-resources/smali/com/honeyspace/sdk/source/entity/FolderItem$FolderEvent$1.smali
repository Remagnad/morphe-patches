.class final Lcom/honeyspace/sdk/source/entity/FolderItem$FolderEvent$1;
.super Lkotlin/jvm/internal/k;
.source "SourceFile"

# interfaces
.implements Lum/e;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/honeyspace/sdk/source/entity/FolderItem$FolderEvent;-><init>(Lum/e;Lum/a;Lum/c;Lkotlinx/coroutines/flow/MutableSharedFlow;Lkotlinx/coroutines/flow/MutableSharedFlow;Lkotlinx/coroutines/flow/MutableSharedFlow;Lkotlinx/coroutines/flow/MutableSharedFlow;Lkotlinx/coroutines/flow/MutableSharedFlow;Lkotlinx/coroutines/flow/MutableSharedFlow;ILkotlin/jvm/internal/f;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lkotlin/jvm/internal/k;",
        "Lum/e;"
    }
.end annotation


# static fields
.field public static final INSTANCE:Lcom/honeyspace/sdk/source/entity/FolderItem$FolderEvent$1;


# direct methods
.method public static constructor <clinit>()V
    .locals 1

    new-instance v0, Lcom/honeyspace/sdk/source/entity/FolderItem$FolderEvent$1;

    invoke-direct {v0}, Lcom/honeyspace/sdk/source/entity/FolderItem$FolderEvent$1;-><init>()V

    sput-object v0, Lcom/honeyspace/sdk/source/entity/FolderItem$FolderEvent$1;->INSTANCE:Lcom/honeyspace/sdk/source/entity/FolderItem$FolderEvent$1;

    return-void
.end method

.method public constructor <init>()V
    .locals 1

    const/4 v0, 0x2

    invoke-direct {p0, v0}, Lkotlin/jvm/internal/k;-><init>(I)V

    return-void
.end method


# virtual methods
.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 2
    check-cast p1, Ljava/lang/Number;

    invoke-virtual {p1}, Ljava/lang/Number;->intValue()I

    move-result p1

    check-cast p2, Lcom/honeyspace/sdk/source/entity/IconItem;

    invoke-virtual {p0, p1, p2}, Lcom/honeyspace/sdk/source/entity/FolderItem$FolderEvent$1;->invoke(ILcom/honeyspace/sdk/source/entity/IconItem;)V

    sget-object p0, Lmm/n;->a:Lmm/n;

    return-object p0
.end method

.method public final invoke(ILcom/honeyspace/sdk/source/entity/IconItem;)V
    .locals 0

    .line 1
    return-void
.end method
