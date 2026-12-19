.class public abstract Li1/d;
.super Ljava/lang/Object;
.source "SourceFile"


# static fields
.field public static final a:Landroidx/datastore/preferences/protobuf/n0;


# direct methods
.method public static constructor <clinit>()V
    .locals 4

    sget-object v0, Landroidx/datastore/preferences/protobuf/c2;->i:Landroidx/datastore/preferences/protobuf/y1;

    sget-object v1, Landroidx/datastore/preferences/protobuf/c2;->k:Landroidx/datastore/preferences/protobuf/a2;

    invoke-static {}, Li1/i;->r()Li1/i;

    move-result-object v2

    new-instance v3, Landroidx/datastore/preferences/protobuf/n0;

    invoke-direct {v3, v0, v1, v2}, Landroidx/datastore/preferences/protobuf/n0;-><init>(Landroidx/datastore/preferences/protobuf/y1;Landroidx/datastore/preferences/protobuf/a2;Li1/i;)V

    sput-object v3, Li1/d;->a:Landroidx/datastore/preferences/protobuf/n0;

    return-void
.end method
