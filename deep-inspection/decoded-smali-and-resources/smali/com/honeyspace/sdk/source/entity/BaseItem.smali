.class public interface abstract Lcom/honeyspace/sdk/source/entity/BaseItem;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/honeyspace/sdk/source/entity/BaseItem$Companion;
    }
.end annotation


# static fields
.field public static final Companion:Lcom/honeyspace/sdk/source/entity/BaseItem$Companion;

.field public static final INVALID_ID:I = -0x1

.field public static final UNDEFINED:I = 0x7fffffff


# direct methods
.method public static constructor <clinit>()V
    .locals 1

    sget-object v0, Lcom/honeyspace/sdk/source/entity/BaseItem$Companion;->$$INSTANCE:Lcom/honeyspace/sdk/source/entity/BaseItem$Companion;

    sput-object v0, Lcom/honeyspace/sdk/source/entity/BaseItem;->Companion:Lcom/honeyspace/sdk/source/entity/BaseItem$Companion;

    return-void
.end method


# virtual methods
.method public abstract getId()I
.end method
