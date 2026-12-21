.class public final Lcom/freebuff/screenagent/Actions$Result;
.super Ljava/lang/Object;
.source "Actions.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/freebuff/screenagent/Actions;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Result"
.end annotation


# instance fields
.field public final action:Lorg/json/JSONObject;

.field public final error:Ljava/lang/String;

.field public final ok:Z


# direct methods
.method private constructor <init>(ZLorg/json/JSONObject;Ljava/lang/String;)V
    .locals 0

    .line 31
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 32
    iput-boolean p1, p0, Lcom/freebuff/screenagent/Actions$Result;->ok:Z

    .line 33
    iput-object p2, p0, Lcom/freebuff/screenagent/Actions$Result;->action:Lorg/json/JSONObject;

    .line 34
    iput-object p3, p0, Lcom/freebuff/screenagent/Actions$Result;->error:Ljava/lang/String;

    .line 35
    return-void
.end method

.method public static fail(Ljava/lang/String;)Lcom/freebuff/screenagent/Actions$Result;
    .locals 3

    .line 42
    new-instance v0, Lcom/freebuff/screenagent/Actions$Result;

    const/4 v1, 0x0

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2, p0}, Lcom/freebuff/screenagent/Actions$Result;-><init>(ZLorg/json/JSONObject;Ljava/lang/String;)V

    return-object v0
.end method

.method public static ok(Lorg/json/JSONObject;)Lcom/freebuff/screenagent/Actions$Result;
    .locals 3

    .line 38
    new-instance v0, Lcom/freebuff/screenagent/Actions$Result;

    const/4 v1, 0x1

    const/4 v2, 0x0

    invoke-direct {v0, v1, p0, v2}, Lcom/freebuff/screenagent/Actions$Result;-><init>(ZLorg/json/JSONObject;Ljava/lang/String;)V

    return-object v0
.end method
