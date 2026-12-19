.class public final Lcom/android/systemui/util/TraceUtils$Companion$namedRunnable$1;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;
.implements Landroid/os/TraceNameSupplier;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/systemui/util/TraceUtils$Companion;->namedRunnable(Ljava/lang/String;Lum/a;)Ljava/lang/Runnable;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation


# instance fields
.field final synthetic $block:Lum/a;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lum/a;"
        }
    .end annotation
.end field

.field final synthetic $tag:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/lang/String;Lum/a;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Lum/a;",
            ")V"
        }
    .end annotation

    iput-object p1, p0, Lcom/android/systemui/util/TraceUtils$Companion$namedRunnable$1;->$tag:Ljava/lang/String;

    iput-object p2, p0, Lcom/android/systemui/util/TraceUtils$Companion$namedRunnable$1;->$block:Lum/a;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public getTraceName()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/android/systemui/util/TraceUtils$Companion$namedRunnable$1;->$tag:Ljava/lang/String;

    return-object p0
.end method

.method public run()V
    .locals 0

    iget-object p0, p0, Lcom/android/systemui/util/TraceUtils$Companion$namedRunnable$1;->$block:Lum/a;

    invoke-interface {p0}, Lum/a;->invoke()Ljava/lang/Object;

    return-void
.end method
