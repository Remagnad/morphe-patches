.class public final enum Lcom/honeyspace/sdk/source/PreferenceDataSource$SortType;
.super Ljava/lang/Enum;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/honeyspace/sdk/source/PreferenceDataSource;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "SortType"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/honeyspace/sdk/source/PreferenceDataSource$SortType;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/honeyspace/sdk/source/PreferenceDataSource$SortType;

.field public static final enum ALPHABETIC_GRID:Lcom/honeyspace/sdk/source/PreferenceDataSource$SortType;

.field public static final enum CUSTOM_GRID:Lcom/honeyspace/sdk/source/PreferenceDataSource$SortType;


# direct methods
.method private static final synthetic $values()[Lcom/honeyspace/sdk/source/PreferenceDataSource$SortType;
    .locals 3

    const/4 v0, 0x2

    new-array v0, v0, [Lcom/honeyspace/sdk/source/PreferenceDataSource$SortType;

    const/4 v1, 0x0

    sget-object v2, Lcom/honeyspace/sdk/source/PreferenceDataSource$SortType;->CUSTOM_GRID:Lcom/honeyspace/sdk/source/PreferenceDataSource$SortType;

    aput-object v2, v0, v1

    const/4 v1, 0x1

    sget-object v2, Lcom/honeyspace/sdk/source/PreferenceDataSource$SortType;->ALPHABETIC_GRID:Lcom/honeyspace/sdk/source/PreferenceDataSource$SortType;

    aput-object v2, v0, v1

    return-object v0
.end method

.method public static constructor <clinit>()V
    .locals 3

    new-instance v0, Lcom/honeyspace/sdk/source/PreferenceDataSource$SortType;

    const-string v1, "CUSTOM_GRID"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lcom/honeyspace/sdk/source/PreferenceDataSource$SortType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/honeyspace/sdk/source/PreferenceDataSource$SortType;->CUSTOM_GRID:Lcom/honeyspace/sdk/source/PreferenceDataSource$SortType;

    new-instance v0, Lcom/honeyspace/sdk/source/PreferenceDataSource$SortType;

    const-string v1, "ALPHABETIC_GRID"

    const/4 v2, 0x1

    invoke-direct {v0, v1, v2}, Lcom/honeyspace/sdk/source/PreferenceDataSource$SortType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/honeyspace/sdk/source/PreferenceDataSource$SortType;->ALPHABETIC_GRID:Lcom/honeyspace/sdk/source/PreferenceDataSource$SortType;

    invoke-static {}, Lcom/honeyspace/sdk/source/PreferenceDataSource$SortType;->$values()[Lcom/honeyspace/sdk/source/PreferenceDataSource$SortType;

    move-result-object v0

    sput-object v0, Lcom/honeyspace/sdk/source/PreferenceDataSource$SortType;->$VALUES:[Lcom/honeyspace/sdk/source/PreferenceDataSource$SortType;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/honeyspace/sdk/source/PreferenceDataSource$SortType;
    .locals 1

    const-class v0, Lcom/honeyspace/sdk/source/PreferenceDataSource$SortType;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/sdk/source/PreferenceDataSource$SortType;

    return-object p0
.end method

.method public static values()[Lcom/honeyspace/sdk/source/PreferenceDataSource$SortType;
    .locals 1

    sget-object v0, Lcom/honeyspace/sdk/source/PreferenceDataSource$SortType;->$VALUES:[Lcom/honeyspace/sdk/source/PreferenceDataSource$SortType;

    invoke-virtual {v0}, [Ljava/lang/Object;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/honeyspace/sdk/source/PreferenceDataSource$SortType;

    return-object v0
.end method
