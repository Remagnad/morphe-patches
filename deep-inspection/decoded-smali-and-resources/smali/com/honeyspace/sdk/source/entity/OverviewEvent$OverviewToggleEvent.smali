.class public final Lcom/honeyspace/sdk/source/entity/OverviewEvent$OverviewToggleEvent;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/honeyspace/sdk/source/entity/OverviewEvent;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/honeyspace/sdk/source/entity/OverviewEvent;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "OverviewToggleEvent"
.end annotation


# static fields
.field public static final INSTANCE:Lcom/honeyspace/sdk/source/entity/OverviewEvent$OverviewToggleEvent;


# direct methods
.method public static constructor <clinit>()V
    .locals 1

    new-instance v0, Lcom/honeyspace/sdk/source/entity/OverviewEvent$OverviewToggleEvent;

    invoke-direct {v0}, Lcom/honeyspace/sdk/source/entity/OverviewEvent$OverviewToggleEvent;-><init>()V

    sput-object v0, Lcom/honeyspace/sdk/source/entity/OverviewEvent$OverviewToggleEvent;->INSTANCE:Lcom/honeyspace/sdk/source/entity/OverviewEvent$OverviewToggleEvent;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method
