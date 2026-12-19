.class final Lcom/honeyspace/ui/common/FastRecyclerView$primaryTouchRecorder$2;
.super Lkotlin/jvm/internal/k;
.source "SourceFile"

# interfaces
.implements Lum/a;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/honeyspace/ui/common/FastRecyclerView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lkotlin/jvm/internal/k;",
        "Lum/a;"
    }
.end annotation


# static fields
.field public static final INSTANCE:Lcom/honeyspace/ui/common/FastRecyclerView$primaryTouchRecorder$2;


# direct methods
.method public static constructor <clinit>()V
    .locals 1

    new-instance v0, Lcom/honeyspace/ui/common/FastRecyclerView$primaryTouchRecorder$2;

    invoke-direct {v0}, Lcom/honeyspace/ui/common/FastRecyclerView$primaryTouchRecorder$2;-><init>()V

    sput-object v0, Lcom/honeyspace/ui/common/FastRecyclerView$primaryTouchRecorder$2;->INSTANCE:Lcom/honeyspace/ui/common/FastRecyclerView$primaryTouchRecorder$2;

    return-void
.end method

.method public constructor <init>()V
    .locals 1

    const/4 v0, 0x0

    invoke-direct {p0, v0}, Lkotlin/jvm/internal/k;-><init>(I)V

    return-void
.end method


# virtual methods
.method public final invoke()Lcom/honeyspace/ui/common/TouchPointRecorder;
    .locals 2

    .line 1
    new-instance p0, Lcom/honeyspace/ui/common/TouchPointRecorder;

    new-instance v0, Landroid/graphics/PointF;

    invoke-direct {v0}, Landroid/graphics/PointF;-><init>()V

    new-instance v1, Landroid/graphics/PointF;

    invoke-direct {v1}, Landroid/graphics/PointF;-><init>()V

    invoke-direct {p0, v0, v1}, Lcom/honeyspace/ui/common/TouchPointRecorder;-><init>(Landroid/graphics/PointF;Landroid/graphics/PointF;)V

    return-object p0
.end method

.method public bridge synthetic invoke()Ljava/lang/Object;
    .locals 0

    .line 2
    invoke-virtual {p0}, Lcom/honeyspace/ui/common/FastRecyclerView$primaryTouchRecorder$2;->invoke()Lcom/honeyspace/ui/common/TouchPointRecorder;

    move-result-object p0

    return-object p0
.end method
