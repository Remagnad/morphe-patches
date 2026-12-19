.class public final Lcom/android/systemui/util/TraceUtils$Companion;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/systemui/util/TraceUtils;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Companion"
.end annotation


# direct methods
.method private constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public synthetic constructor <init>(Lkotlin/jvm/internal/f;)V
    .locals 0

    .line 1
    invoke-direct {p0}, Lcom/android/systemui/util/TraceUtils$Companion;-><init>()V

    return-void
.end method


# virtual methods
.method public final namedRunnable(Ljava/lang/String;Lum/a;)Ljava/lang/Runnable;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Lum/a;",
            ")",
            "Ljava/lang/Runnable;"
        }
    .end annotation

    const-string p0, "tag"

    invoke-static {p1, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string p0, "block"

    invoke-static {p2, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance p0, Lcom/android/systemui/util/TraceUtils$Companion$namedRunnable$1;

    invoke-direct {p0, p1, p2}, Lcom/android/systemui/util/TraceUtils$Companion$namedRunnable$1;-><init>(Ljava/lang/String;Lum/a;)V

    return-object p0
.end method

.method public final traceRunnable(Ljava/lang/String;Lum/a;)Ljava/lang/Runnable;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Lum/a;",
            ")",
            "Ljava/lang/Runnable;"
        }
    .end annotation

    const-string p0, "tag"

    invoke-static {p1, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string p0, "block"

    invoke-static {p2, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance p0, Lcom/android/systemui/util/TraceUtils$Companion$traceRunnable$1;

    invoke-direct {p0, p1, p2}, Lcom/android/systemui/util/TraceUtils$Companion$traceRunnable$1;-><init>(Ljava/lang/String;Lum/a;)V

    return-object p0
.end method
