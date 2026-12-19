.class public final Lcom/honeyspace/common/performance/TraceBuilders;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/honeyspace/common/log/LogTag;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/honeyspace/common/performance/TraceBuilders$Companion;
    }
.end annotation


# static fields
.field public static final Companion:Lcom/honeyspace/common/performance/TraceBuilders$Companion;

.field public static final SLOW_DELIVERY_THRESHOLD_MS:J = 0x10L

.field public static final SLOW_DISPATCH_THRESHOLD_MS:J = 0x8L

.field public static final TRACE_TAG_APP:J = 0x1000L

.field public static final TRACE_TAG_VIEW:J = 0x8L


# instance fields
.field private final tag:Ljava/lang/String;


# direct methods
.method public static constructor <clinit>()V
    .locals 2

    new-instance v0, Lcom/honeyspace/common/performance/TraceBuilders$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/honeyspace/common/performance/TraceBuilders$Companion;-><init>(Lkotlin/jvm/internal/f;)V

    sput-object v0, Lcom/honeyspace/common/performance/TraceBuilders;->Companion:Lcom/honeyspace/common/performance/TraceBuilders$Companion;

    return-void
.end method

.method public constructor <init>()V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-string v0, "TraceBuilders"

    iput-object v0, p0, Lcom/honeyspace/common/performance/TraceBuilders;->tag:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public getTag()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/common/performance/TraceBuilders;->tag:Ljava/lang/String;

    return-object p0
.end method
