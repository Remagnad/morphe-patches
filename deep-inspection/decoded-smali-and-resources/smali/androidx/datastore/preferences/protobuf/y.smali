.class public final enum Landroidx/datastore/preferences/protobuf/y;
.super Ljava/lang/Enum;
.source "SourceFile"


# static fields
.field public static final enum e:Landroidx/datastore/preferences/protobuf/y;

.field public static final enum h:Landroidx/datastore/preferences/protobuf/y;

.field public static final enum i:Landroidx/datastore/preferences/protobuf/y;

.field public static final enum j:Landroidx/datastore/preferences/protobuf/y;

.field public static final enum k:Landroidx/datastore/preferences/protobuf/y;

.field public static final enum l:Landroidx/datastore/preferences/protobuf/y;

.field public static final synthetic m:[Landroidx/datastore/preferences/protobuf/y;


# direct methods
.method public static constructor <clinit>()V
    .locals 15

    new-instance v0, Landroidx/datastore/preferences/protobuf/y;

    const-string v1, "GET_MEMOIZED_IS_INITIALIZED"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Landroidx/datastore/preferences/protobuf/y;-><init>(Ljava/lang/String;I)V

    sput-object v0, Landroidx/datastore/preferences/protobuf/y;->e:Landroidx/datastore/preferences/protobuf/y;

    new-instance v1, Landroidx/datastore/preferences/protobuf/y;

    const-string v3, "SET_MEMOIZED_IS_INITIALIZED"

    const/4 v4, 0x1

    invoke-direct {v1, v3, v4}, Landroidx/datastore/preferences/protobuf/y;-><init>(Ljava/lang/String;I)V

    sput-object v1, Landroidx/datastore/preferences/protobuf/y;->h:Landroidx/datastore/preferences/protobuf/y;

    new-instance v3, Landroidx/datastore/preferences/protobuf/y;

    const-string v5, "BUILD_MESSAGE_INFO"

    const/4 v6, 0x2

    invoke-direct {v3, v5, v6}, Landroidx/datastore/preferences/protobuf/y;-><init>(Ljava/lang/String;I)V

    sput-object v3, Landroidx/datastore/preferences/protobuf/y;->i:Landroidx/datastore/preferences/protobuf/y;

    new-instance v5, Landroidx/datastore/preferences/protobuf/y;

    const-string v7, "NEW_MUTABLE_INSTANCE"

    const/4 v8, 0x3

    invoke-direct {v5, v7, v8}, Landroidx/datastore/preferences/protobuf/y;-><init>(Ljava/lang/String;I)V

    sput-object v5, Landroidx/datastore/preferences/protobuf/y;->j:Landroidx/datastore/preferences/protobuf/y;

    new-instance v7, Landroidx/datastore/preferences/protobuf/y;

    const-string v9, "NEW_BUILDER"

    const/4 v10, 0x4

    invoke-direct {v7, v9, v10}, Landroidx/datastore/preferences/protobuf/y;-><init>(Ljava/lang/String;I)V

    sput-object v7, Landroidx/datastore/preferences/protobuf/y;->k:Landroidx/datastore/preferences/protobuf/y;

    new-instance v9, Landroidx/datastore/preferences/protobuf/y;

    const-string v11, "GET_DEFAULT_INSTANCE"

    const/4 v12, 0x5

    invoke-direct {v9, v11, v12}, Landroidx/datastore/preferences/protobuf/y;-><init>(Ljava/lang/String;I)V

    sput-object v9, Landroidx/datastore/preferences/protobuf/y;->l:Landroidx/datastore/preferences/protobuf/y;

    new-instance v11, Landroidx/datastore/preferences/protobuf/y;

    const-string v13, "GET_PARSER"

    const/4 v14, 0x6

    invoke-direct {v11, v13, v14}, Landroidx/datastore/preferences/protobuf/y;-><init>(Ljava/lang/String;I)V

    const/4 v13, 0x7

    new-array v13, v13, [Landroidx/datastore/preferences/protobuf/y;

    aput-object v0, v13, v2

    aput-object v1, v13, v4

    aput-object v3, v13, v6

    aput-object v5, v13, v8

    aput-object v7, v13, v10

    aput-object v9, v13, v12

    aput-object v11, v13, v14

    sput-object v13, Landroidx/datastore/preferences/protobuf/y;->m:[Landroidx/datastore/preferences/protobuf/y;

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;I)V
    .locals 0

    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Landroidx/datastore/preferences/protobuf/y;
    .locals 1

    const-class v0, Landroidx/datastore/preferences/protobuf/y;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Landroidx/datastore/preferences/protobuf/y;

    return-object p0
.end method

.method public static values()[Landroidx/datastore/preferences/protobuf/y;
    .locals 1

    sget-object v0, Landroidx/datastore/preferences/protobuf/y;->m:[Landroidx/datastore/preferences/protobuf/y;

    invoke-virtual {v0}, [Landroidx/datastore/preferences/protobuf/y;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Landroidx/datastore/preferences/protobuf/y;

    return-object v0
.end method
