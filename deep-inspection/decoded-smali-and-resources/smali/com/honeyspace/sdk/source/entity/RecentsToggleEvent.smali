.class public final Lcom/honeyspace/sdk/source/entity/RecentsToggleEvent;
.super Lcom/honeyspace/sdk/source/entity/TaskViewEvent;
.source "SourceFile"


# static fields
.field public static final INSTANCE:Lcom/honeyspace/sdk/source/entity/RecentsToggleEvent;


# direct methods
.method public static constructor <clinit>()V
    .locals 1

    new-instance v0, Lcom/honeyspace/sdk/source/entity/RecentsToggleEvent;

    invoke-direct {v0}, Lcom/honeyspace/sdk/source/entity/RecentsToggleEvent;-><init>()V

    sput-object v0, Lcom/honeyspace/sdk/source/entity/RecentsToggleEvent;->INSTANCE:Lcom/honeyspace/sdk/source/entity/RecentsToggleEvent;

    return-void
.end method

.method private constructor <init>()V
    .locals 1

    const/4 v0, 0x0

    invoke-direct {p0, v0}, Lcom/honeyspace/sdk/source/entity/TaskViewEvent;-><init>(Lkotlin/jvm/internal/f;)V

    return-void
.end method
