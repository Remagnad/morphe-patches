.class public final Lcom/android/systemui/util/TraceUtils;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/systemui/util/TraceUtils$Companion;
    }
.end annotation


# static fields
.field public static final Companion:Lcom/android/systemui/util/TraceUtils$Companion;


# direct methods
.method public static constructor <clinit>()V
    .locals 2

    new-instance v0, Lcom/android/systemui/util/TraceUtils$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/android/systemui/util/TraceUtils$Companion;-><init>(Lkotlin/jvm/internal/f;)V

    sput-object v0, Lcom/android/systemui/util/TraceUtils;->Companion:Lcom/android/systemui/util/TraceUtils$Companion;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method
