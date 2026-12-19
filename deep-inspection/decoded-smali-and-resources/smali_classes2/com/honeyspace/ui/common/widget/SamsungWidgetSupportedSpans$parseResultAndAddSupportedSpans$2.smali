.class final Lcom/honeyspace/ui/common/widget/SamsungWidgetSupportedSpans$parseResultAndAddSupportedSpans$2;
.super Lkotlin/jvm/internal/k;
.source "SourceFile"

# interfaces
.implements Lum/e;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/honeyspace/ui/common/widget/SamsungWidgetSupportedSpans;->parseResultAndAddSupportedSpans([Ljava/lang/String;Landroid/graphics/Point;)V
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
.field public static final INSTANCE:Lcom/honeyspace/ui/common/widget/SamsungWidgetSupportedSpans$parseResultAndAddSupportedSpans$2;


# direct methods
.method public static constructor <clinit>()V
    .locals 1

    new-instance v0, Lcom/honeyspace/ui/common/widget/SamsungWidgetSupportedSpans$parseResultAndAddSupportedSpans$2;

    invoke-direct {v0}, Lcom/honeyspace/ui/common/widget/SamsungWidgetSupportedSpans$parseResultAndAddSupportedSpans$2;-><init>()V

    sput-object v0, Lcom/honeyspace/ui/common/widget/SamsungWidgetSupportedSpans$parseResultAndAddSupportedSpans$2;->INSTANCE:Lcom/honeyspace/ui/common/widget/SamsungWidgetSupportedSpans$parseResultAndAddSupportedSpans$2;

    return-void
.end method

.method public constructor <init>()V
    .locals 1

    const/4 v0, 0x2

    invoke-direct {p0, v0}, Lkotlin/jvm/internal/k;-><init>(I)V

    return-void
.end method


# virtual methods
.method public final invoke([I[I)Ljava/lang/Integer;
    .locals 3

    const/4 p0, 0x0

    .line 2
    aget v0, p1, p0

    const/4 v1, 0x1

    aget p1, p1, v1

    mul-int v2, v0, p1

    aget p0, p2, p0

    aget p2, p2, v1

    mul-int v1, p0, p2

    if-ne v2, v1, :cond_0

    goto :goto_0

    :cond_0
    mul-int/2addr v0, p1

    mul-int/2addr p0, p2

    :goto_0
    sub-int/2addr v0, p0

    .line 3
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 1
    check-cast p1, [I

    check-cast p2, [I

    invoke-virtual {p0, p1, p2}, Lcom/honeyspace/ui/common/widget/SamsungWidgetSupportedSpans$parseResultAndAddSupportedSpans$2;->invoke([I[I)Ljava/lang/Integer;

    move-result-object p0

    return-object p0
.end method
