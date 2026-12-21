.class public final Lcom/freebuff/screenagent/AgentApiClient$ApiException;
.super Ljava/lang/Exception;
.source "AgentApiClient.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/freebuff/screenagent/AgentApiClient;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "ApiException"
.end annotation


# instance fields
.field public final code:Ljava/lang/String;

.field public final status:I


# direct methods
.method public constructor <init>(ILjava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 23
    invoke-direct {p0, p3}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    .line 24
    iput p1, p0, Lcom/freebuff/screenagent/AgentApiClient$ApiException;->status:I

    .line 25
    iput-object p2, p0, Lcom/freebuff/screenagent/AgentApiClient$ApiException;->code:Ljava/lang/String;

    .line 26
    return-void
.end method
