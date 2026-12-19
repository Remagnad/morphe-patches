.class public final Lcom/honeyspace/sdk/source/entity/TaskbarEvent$Initialized;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/honeyspace/sdk/source/entity/TaskbarEvent;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/honeyspace/sdk/source/entity/TaskbarEvent;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Initialized"
.end annotation


# static fields
.field public static final INSTANCE:Lcom/honeyspace/sdk/source/entity/TaskbarEvent$Initialized;


# direct methods
.method public static constructor <clinit>()V
    .locals 1

    new-instance v0, Lcom/honeyspace/sdk/source/entity/TaskbarEvent$Initialized;

    invoke-direct {v0}, Lcom/honeyspace/sdk/source/entity/TaskbarEvent$Initialized;-><init>()V

    sput-object v0, Lcom/honeyspace/sdk/source/entity/TaskbarEvent$Initialized;->INSTANCE:Lcom/honeyspace/sdk/source/entity/TaskbarEvent$Initialized;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method
