.class public final Lcom/honeyspace/gesture/inputconsumer/InputConsumer$Companion$NO_OP$1;
.super Lcom/honeyspace/gesture/inputconsumer/InputConsumer;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/honeyspace/gesture/inputconsumer/InputConsumer;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation


# instance fields
.field private final name:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 1

    invoke-direct {p0}, Lcom/honeyspace/gesture/inputconsumer/InputConsumer;-><init>()V

    const-string v0, "NO_OP"

    iput-object v0, p0, Lcom/honeyspace/gesture/inputconsumer/InputConsumer$Companion$NO_OP$1;->name:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public getName()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/gesture/inputconsumer/InputConsumer$Companion$NO_OP$1;->name:Ljava/lang/String;

    return-object p0
.end method
