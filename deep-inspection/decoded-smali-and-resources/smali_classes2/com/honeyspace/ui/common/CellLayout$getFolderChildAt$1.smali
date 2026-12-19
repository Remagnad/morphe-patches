.class final Lcom/honeyspace/ui/common/CellLayout$getFolderChildAt$1;
.super Lkotlin/jvm/internal/k;
.source "SourceFile"

# interfaces
.implements Lum/c;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/honeyspace/ui/common/CellLayout;->getFolderChildAt(II)Lcom/honeyspace/ui/common/iconview/FolderIconView;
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
.field public static final INSTANCE:Lcom/honeyspace/ui/common/CellLayout$getFolderChildAt$1;


# direct methods
.method public static constructor <clinit>()V
    .locals 1

    new-instance v0, Lcom/honeyspace/ui/common/CellLayout$getFolderChildAt$1;

    invoke-direct {v0}, Lcom/honeyspace/ui/common/CellLayout$getFolderChildAt$1;-><init>()V

    sput-object v0, Lcom/honeyspace/ui/common/CellLayout$getFolderChildAt$1;->INSTANCE:Lcom/honeyspace/ui/common/CellLayout$getFolderChildAt$1;

    return-void
.end method

.method public constructor <init>()V
    .locals 1

    const/4 v0, 0x1

    invoke-direct {p0, v0}, Lkotlin/jvm/internal/k;-><init>(I)V

    return-void
.end method


# virtual methods
.method public final invoke(Lcom/honeyspace/ui/common/iconview/FolderIconView;)Ljava/lang/Boolean;
    .locals 0

    const-string p0, "it"

    invoke-static {p1, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1
    invoke-virtual {p1}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object p0

    instance-of p0, p0, Lcom/honeyspace/ui/common/CellLayout$LayoutParams;

    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 2
    check-cast p1, Lcom/honeyspace/ui/common/iconview/FolderIconView;

    invoke-virtual {p0, p1}, Lcom/honeyspace/ui/common/CellLayout$getFolderChildAt$1;->invoke(Lcom/honeyspace/ui/common/iconview/FolderIconView;)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method
