.class final Lcom/honeyspace/ui/common/drag/DragInfo$2;
.super Lkotlin/jvm/internal/k;
.source "SourceFile"

# interfaces
.implements Lum/e;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/honeyspace/ui/common/drag/DragInfo;-><init>(Ljava/util/List;Lcom/honeyspace/ui/common/drag/DragType;Lum/c;Lum/e;ILkotlin/jvm/internal/f;)V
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
.field public static final INSTANCE:Lcom/honeyspace/ui/common/drag/DragInfo$2;


# direct methods
.method public static constructor <clinit>()V
    .locals 1

    new-instance v0, Lcom/honeyspace/ui/common/drag/DragInfo$2;

    invoke-direct {v0}, Lcom/honeyspace/ui/common/drag/DragInfo$2;-><init>()V

    sput-object v0, Lcom/honeyspace/ui/common/drag/DragInfo$2;->INSTANCE:Lcom/honeyspace/ui/common/drag/DragInfo$2;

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
    check-cast p1, Lcom/honeyspace/ui/common/drag/DropTarget;

    check-cast p2, Lcom/honeyspace/ui/common/drag/DragInfo;

    invoke-virtual {p0, p1, p2}, Lcom/honeyspace/ui/common/drag/DragInfo$2;->invoke(Lcom/honeyspace/ui/common/drag/DropTarget;Lcom/honeyspace/ui/common/drag/DragInfo;)V

    sget-object p0, Lmm/n;->a:Lmm/n;

    return-object p0
.end method

.method public final invoke(Lcom/honeyspace/ui/common/drag/DropTarget;Lcom/honeyspace/ui/common/drag/DragInfo;)V
    .locals 0

    .line 1
    const-string p0, "<anonymous parameter 0>"

    invoke-static {p1, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string p0, "<anonymous parameter 1>"

    invoke-static {p2, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    return-void
.end method
