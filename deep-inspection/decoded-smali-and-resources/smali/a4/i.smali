.class public final enum La4/i;
.super Ljava/lang/Enum;
.source "SourceFile"


# static fields
.field public static final enum e:La4/i;

.field public static final enum h:La4/i;

.field public static final enum i:La4/i;

.field public static final enum j:La4/i;

.field public static final enum k:La4/i;

.field public static final enum l:La4/i;

.field public static final synthetic m:[La4/i;


# direct methods
.method public static constructor <clinit>()V
    .locals 13

    new-instance v0, La4/i;

    const-string v1, "SET_ANIMATION"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, La4/i;-><init>(Ljava/lang/String;I)V

    sput-object v0, La4/i;->e:La4/i;

    new-instance v1, La4/i;

    const-string v3, "SET_PROGRESS"

    const/4 v4, 0x1

    invoke-direct {v1, v3, v4}, La4/i;-><init>(Ljava/lang/String;I)V

    sput-object v1, La4/i;->h:La4/i;

    new-instance v3, La4/i;

    const-string v5, "SET_REPEAT_MODE"

    const/4 v6, 0x2

    invoke-direct {v3, v5, v6}, La4/i;-><init>(Ljava/lang/String;I)V

    sput-object v3, La4/i;->i:La4/i;

    new-instance v5, La4/i;

    const-string v7, "SET_REPEAT_COUNT"

    const/4 v8, 0x3

    invoke-direct {v5, v7, v8}, La4/i;-><init>(Ljava/lang/String;I)V

    sput-object v5, La4/i;->j:La4/i;

    new-instance v7, La4/i;

    const-string v9, "SET_IMAGE_ASSETS"

    const/4 v10, 0x4

    invoke-direct {v7, v9, v10}, La4/i;-><init>(Ljava/lang/String;I)V

    sput-object v7, La4/i;->k:La4/i;

    new-instance v9, La4/i;

    const-string v11, "PLAY_OPTION"

    const/4 v12, 0x5

    invoke-direct {v9, v11, v12}, La4/i;-><init>(Ljava/lang/String;I)V

    sput-object v9, La4/i;->l:La4/i;

    const/4 v11, 0x6

    new-array v11, v11, [La4/i;

    aput-object v0, v11, v2

    aput-object v1, v11, v4

    aput-object v3, v11, v6

    aput-object v5, v11, v8

    aput-object v7, v11, v10

    aput-object v9, v11, v12

    sput-object v11, La4/i;->m:[La4/i;

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;I)V
    .locals 0

    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)La4/i;
    .locals 1

    const-class v0, La4/i;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, La4/i;

    return-object p0
.end method

.method public static values()[La4/i;
    .locals 1

    sget-object v0, La4/i;->m:[La4/i;

    invoke-virtual {v0}, [La4/i;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [La4/i;

    return-object v0
.end method
