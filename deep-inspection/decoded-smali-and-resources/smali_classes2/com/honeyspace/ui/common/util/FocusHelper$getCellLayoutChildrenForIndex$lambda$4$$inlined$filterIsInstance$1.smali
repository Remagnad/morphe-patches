.class public final Lcom/honeyspace/ui/common/util/FocusHelper$getCellLayoutChildrenForIndex$lambda$4$$inlined$filterIsInstance$1;
.super Lkotlin/jvm/internal/k;
.source "SourceFile"

# interfaces
.implements Lum/c;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/honeyspace/ui/common/util/FocusHelper;->getCellLayoutChildrenForIndex(Landroid/view/ViewGroup;I)Lcom/honeyspace/ui/common/CellLayout;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lkotlin/jvm/internal/k;",
        "Lum/c;"
    }
.end annotation


# static fields
.field public static final INSTANCE:Lcom/honeyspace/ui/common/util/FocusHelper$getCellLayoutChildrenForIndex$lambda$4$$inlined$filterIsInstance$1;


# direct methods
.method public static constructor <clinit>()V
    .locals 1

    new-instance v0, Lcom/honeyspace/ui/common/util/FocusHelper$getCellLayoutChildrenForIndex$lambda$4$$inlined$filterIsInstance$1;

    invoke-direct {v0}, Lcom/honeyspace/ui/common/util/FocusHelper$getCellLayoutChildrenForIndex$lambda$4$$inlined$filterIsInstance$1;-><init>()V

    sput-object v0, Lcom/honeyspace/ui/common/util/FocusHelper$getCellLayoutChildrenForIndex$lambda$4$$inlined$filterIsInstance$1;->INSTANCE:Lcom/honeyspace/ui/common/util/FocusHelper$getCellLayoutChildrenForIndex$lambda$4$$inlined$filterIsInstance$1;

    return-void
.end method

.method public constructor <init>()V
    .locals 1

    const/4 v0, 0x1

    invoke-direct {p0, v0}, Lkotlin/jvm/internal/k;-><init>(I)V

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)Ljava/lang/Boolean;
    .locals 0

    .line 1
    instance-of p0, p1, Lcom/honeyspace/ui/common/CellLayout;

    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 2
    invoke-virtual {p0, p1}, Lcom/honeyspace/ui/common/util/FocusHelper$getCellLayoutChildrenForIndex$lambda$4$$inlined$filterIsInstance$1;->invoke(Ljava/lang/Object;)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method
