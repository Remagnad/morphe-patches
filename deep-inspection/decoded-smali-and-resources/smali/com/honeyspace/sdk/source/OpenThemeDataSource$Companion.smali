.class public final Lcom/honeyspace/sdk/source/OpenThemeDataSource$Companion;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/honeyspace/sdk/source/OpenThemeDataSource;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Companion"
.end annotation


# static fields
.field static final synthetic $$INSTANCE:Lcom/honeyspace/sdk/source/OpenThemeDataSource$Companion;

.field public static final INVALID_COLOR:I = 0x1ffffff

.field public static final INVALID_INT_VALUE:I = -0x1

.field public static final INVALID_RESOURCE_ID:I


# direct methods
.method public static constructor <clinit>()V
    .locals 1

    new-instance v0, Lcom/honeyspace/sdk/source/OpenThemeDataSource$Companion;

    invoke-direct {v0}, Lcom/honeyspace/sdk/source/OpenThemeDataSource$Companion;-><init>()V

    sput-object v0, Lcom/honeyspace/sdk/source/OpenThemeDataSource$Companion;->$$INSTANCE:Lcom/honeyspace/sdk/source/OpenThemeDataSource$Companion;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method
