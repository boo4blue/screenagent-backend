.class public Lcom/freebuff/screenagent/AgentApiClient;
.super Ljava/lang/Object;
.source "AgentApiClient.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/freebuff/screenagent/AgentApiClient$ApiException;
    }
.end annotation


# instance fields
.field private volatile active:Ljava/net/HttpURLConnection;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 17
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static join(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    .line 62
    if-nez p0, :cond_0

    const-string p0, ""

    goto :goto_0

    :cond_0
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    .line 63
    :goto_0
    const-string v0, "/"

    invoke-virtual {p0, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    const/4 v1, 0x0

    invoke-virtual {p0, v1, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    goto :goto_0

    .line 64
    :cond_1
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static readAll(Ljava/io/InputStream;)Ljava/lang/String;
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 134
    if-nez p0, :cond_0

    const-string p0, ""

    return-object p0

    .line 135
    :cond_0
    new-instance v0, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v0}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 136
    const/16 v1, 0x1000

    new-array v1, v1, [B

    .line 137
    nop

    .line 139
    const/4 v2, 0x0

    move v3, v2

    .line 140
    :goto_0
    :try_start_0
    invoke-virtual {p0, v1}, Ljava/io/InputStream;->read([B)I

    move-result v4

    const/4 v5, -0x1

    if-eq v4, v5, :cond_2

    .line 141
    add-int/2addr v3, v4

    .line 142
    const/high16 v5, 0x200000

    if-gt v3, v5, :cond_1

    .line 143
    invoke-virtual {v0, v1, v2, v4}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    goto :goto_0

    .line 142
    :cond_1
    new-instance v0, Ljava/io/IOException;

    const-string v1, "Response is too large."

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 145
    :cond_2
    if-eqz p0, :cond_3

    invoke-virtual {p0}, Ljava/io/InputStream;->close()V

    .line 146
    :cond_3
    new-instance p0, Ljava/lang/String;

    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v0

    sget-object v1, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {p0, v0, v1}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    return-object p0

    .line 139
    :catchall_0
    move-exception v0

    if-eqz p0, :cond_4

    :try_start_1
    invoke-virtual {p0}, Ljava/io/InputStream;->close()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_1

    :catchall_1
    move-exception p0

    invoke-virtual {v0, p0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_4
    :goto_1
    throw v0
.end method

.method private request(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lorg/json/JSONObject;I)Lorg/json/JSONObject;
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/freebuff/screenagent/AgentApiClient$ApiException;
        }
    .end annotation

    .line 68
    const-string v0, "error"

    .line 70
    const/4 v1, 0x0

    const/4 v2, 0x0

    :try_start_0
    new-instance v3, Ljava/net/URL;

    invoke-direct {v3, p2}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    .line 71
    invoke-virtual {v3}, Ljava/net/URL;->openConnection()Ljava/net/URLConnection;

    move-result-object p2

    check-cast p2, Ljava/net/HttpURLConnection;
    :try_end_0
    .catch Lcom/freebuff/screenagent/AgentApiClient$ApiException; {:try_start_0 .. :try_end_0} :catch_8
    .catch Ljava/net/SocketTimeoutException; {:try_start_0 .. :try_end_0} :catch_7
    .catch Ljava/net/MalformedURLException; {:try_start_0 .. :try_end_0} :catch_6
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_5
    .catchall {:try_start_0 .. :try_end_0} :catchall_3

    .line 72
    :try_start_1
    iput-object p2, p0, Lcom/freebuff/screenagent/AgentApiClient;->active:Ljava/net/HttpURLConnection;

    .line 73
    const/16 v3, 0x1f40

    invoke-virtual {p2, v3}, Ljava/net/HttpURLConnection;->setConnectTimeout(I)V

    .line 74
    invoke-virtual {p2, p5}, Ljava/net/HttpURLConnection;->setReadTimeout(I)V

    .line 75
    invoke-virtual {p2, p1}, Ljava/net/HttpURLConnection;->setRequestMethod(Ljava/lang/String;)V

    .line 76
    const-string p1, "Accept"

    const-string p5, "application/json"

    invoke-virtual {p2, p1, p5}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 77
    if-eqz p3, :cond_0

    invoke-virtual {p3}, Ljava/lang/String;->isEmpty()Z

    move-result p1

    if-nez p1, :cond_0

    .line 78
    const-string p1, "Authorization"

    new-instance p5, Ljava/lang/StringBuilder;

    invoke-direct {p5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Bearer "

    invoke-virtual {p5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p5

    invoke-virtual {p5, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p2, p1, p3}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 80
    :cond_0
    if-eqz p4, :cond_2

    .line 81
    invoke-virtual {p4}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object p1

    sget-object p3, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {p1, p3}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object p1

    .line 82
    const/4 p3, 0x1

    invoke-virtual {p2, p3}, Ljava/net/HttpURLConnection;->setDoOutput(Z)V

    .line 83
    const-string p3, "Content-Type"

    const-string p4, "application/json; charset=utf-8"

    invoke-virtual {p2, p3, p4}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 84
    array-length p3, p1

    invoke-virtual {p2, p3}, Ljava/net/HttpURLConnection;->setFixedLengthStreamingMode(I)V

    .line 85
    invoke-virtual {p2}, Ljava/net/HttpURLConnection;->getOutputStream()Ljava/io/OutputStream;

    move-result-object p3
    :try_end_1
    .catch Lcom/freebuff/screenagent/AgentApiClient$ApiException; {:try_start_1 .. :try_end_1} :catch_4
    .catch Ljava/net/SocketTimeoutException; {:try_start_1 .. :try_end_1} :catch_3
    .catch Ljava/net/MalformedURLException; {:try_start_1 .. :try_end_1} :catch_2
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_4

    .line 86
    :try_start_2
    invoke-virtual {p3, p1}, Ljava/io/OutputStream;->write([B)V

    .line 87
    invoke-virtual {p3}, Ljava/io/OutputStream;->flush()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 88
    if-eqz p3, :cond_2

    :try_start_3
    invoke-virtual {p3}, Ljava/io/OutputStream;->close()V
    :try_end_3
    .catch Lcom/freebuff/screenagent/AgentApiClient$ApiException; {:try_start_3 .. :try_end_3} :catch_4
    .catch Ljava/net/SocketTimeoutException; {:try_start_3 .. :try_end_3} :catch_3
    .catch Ljava/net/MalformedURLException; {:try_start_3 .. :try_end_3} :catch_2
    .catch Ljava/io/IOException; {:try_start_3 .. :try_end_3} :catch_1
    .catchall {:try_start_3 .. :try_end_3} :catchall_4

    goto :goto_1

    .line 85
    :catchall_0
    move-exception p1

    if-eqz p3, :cond_1

    :try_start_4
    invoke-virtual {p3}, Ljava/io/OutputStream;->close()V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    goto :goto_0

    :catchall_1
    move-exception p3

    :try_start_5
    invoke-virtual {p1, p3}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_1
    :goto_0
    throw p1

    .line 91
    :cond_2
    :goto_1
    invoke-virtual {p2}, Ljava/net/HttpURLConnection;->getResponseCode()I

    move-result p1

    .line 92
    const/16 p3, 0x190

    if-lt p1, p3, :cond_3

    invoke-virtual {p2}, Ljava/net/HttpURLConnection;->getErrorStream()Ljava/io/InputStream;

    move-result-object p4

    goto :goto_2

    :cond_3
    invoke-virtual {p2}, Ljava/net/HttpURLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object p4

    .line 93
    :goto_2
    invoke-static {p4}, Lcom/freebuff/screenagent/AgentApiClient;->readAll(Ljava/io/InputStream;)Ljava/lang/String;

    move-result-object p4

    .line 94
    nop

    .line 95
    if-eqz p4, :cond_4

    invoke-virtual {p4}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p5

    invoke-virtual {p5}, Ljava/lang/String;->isEmpty()Z

    move-result p5
    :try_end_5
    .catch Lcom/freebuff/screenagent/AgentApiClient$ApiException; {:try_start_5 .. :try_end_5} :catch_4
    .catch Ljava/net/SocketTimeoutException; {:try_start_5 .. :try_end_5} :catch_3
    .catch Ljava/net/MalformedURLException; {:try_start_5 .. :try_end_5} :catch_2
    .catch Ljava/io/IOException; {:try_start_5 .. :try_end_5} :catch_1
    .catchall {:try_start_5 .. :try_end_5} :catchall_4

    if-nez p5, :cond_4

    .line 97
    :try_start_6
    new-instance p5, Lorg/json/JSONObject;

    invoke-direct {p5, p4}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V
    :try_end_6
    .catch Lorg/json/JSONException; {:try_start_6 .. :try_end_6} :catch_0
    .catch Lcom/freebuff/screenagent/AgentApiClient$ApiException; {:try_start_6 .. :try_end_6} :catch_4
    .catch Ljava/net/SocketTimeoutException; {:try_start_6 .. :try_end_6} :catch_3
    .catch Ljava/net/MalformedURLException; {:try_start_6 .. :try_end_6} :catch_2
    .catch Ljava/io/IOException; {:try_start_6 .. :try_end_6} :catch_1
    .catchall {:try_start_6 .. :try_end_6} :catchall_4

    .line 100
    goto :goto_3

    .line 98
    :catch_0
    move-exception p4

    .line 102
    :cond_4
    move-object p5, v2

    :goto_3
    if-lt p1, p3, :cond_7

    .line 103
    if-eqz p5, :cond_5

    :try_start_7
    invoke-virtual {p5, v0}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result p3

    if-eqz p3, :cond_5

    .line 104
    const-string p3, "The server returned an error."

    invoke-virtual {p5, v0, p3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p3

    goto :goto_4

    .line 105
    :cond_5
    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    const-string p4, "The server returned an error ("

    invoke-virtual {p3, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p3

    const-string p4, ")."

    invoke-virtual {p3, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3
    :try_end_7
    .catch Lcom/freebuff/screenagent/AgentApiClient$ApiException; {:try_start_7 .. :try_end_7} :catch_4
    .catch Ljava/net/SocketTimeoutException; {:try_start_7 .. :try_end_7} :catch_3
    .catch Ljava/net/MalformedURLException; {:try_start_7 .. :try_end_7} :catch_2
    .catch Ljava/io/IOException; {:try_start_7 .. :try_end_7} :catch_1
    .catchall {:try_start_7 .. :try_end_7} :catchall_4

    .line 106
    :goto_4
    const-string p4, "HTTP_"

    if-eqz p5, :cond_6

    :try_start_8
    const-string v0, "code"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p4

    invoke-virtual {p4, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p4

    invoke-virtual {p4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p4

    invoke-virtual {p5, v0, p4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p4

    goto :goto_5

    :cond_6
    new-instance p5, Ljava/lang/StringBuilder;

    invoke-direct {p5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p5, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p4

    invoke-virtual {p4, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p4

    invoke-virtual {p4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p4

    .line 107
    :goto_5
    new-instance p5, Lcom/freebuff/screenagent/AgentApiClient$ApiException;

    invoke-direct {p5, p1, p4, p3}, Lcom/freebuff/screenagent/AgentApiClient$ApiException;-><init>(ILjava/lang/String;Ljava/lang/String;)V

    throw p5
    :try_end_8
    .catch Lcom/freebuff/screenagent/AgentApiClient$ApiException; {:try_start_8 .. :try_end_8} :catch_4
    .catch Ljava/net/SocketTimeoutException; {:try_start_8 .. :try_end_8} :catch_3
    .catch Ljava/net/MalformedURLException; {:try_start_8 .. :try_end_8} :catch_2
    .catch Ljava/io/IOException; {:try_start_8 .. :try_end_8} :catch_1
    .catchall {:try_start_8 .. :try_end_8} :catchall_4

    .line 109
    :cond_7
    if-eqz p5, :cond_9

    .line 112
    nop

    .line 122
    iput-object v2, p0, Lcom/freebuff/screenagent/AgentApiClient;->active:Ljava/net/HttpURLConnection;

    .line 123
    if-eqz p2, :cond_8

    .line 125
    :try_start_9
    invoke-virtual {p2}, Ljava/net/HttpURLConnection;->disconnect()V
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_2

    .line 128
    goto :goto_6

    .line 126
    :catchall_2
    move-exception p1

    .line 112
    :cond_8
    :goto_6
    return-object p5

    .line 110
    :cond_9
    :try_start_a
    new-instance p3, Lcom/freebuff/screenagent/AgentApiClient$ApiException;

    const-string p4, "BAD_RESPONSE"

    const-string p5, "The server sent an invalid response."

    invoke-direct {p3, p1, p4, p5}, Lcom/freebuff/screenagent/AgentApiClient$ApiException;-><init>(ILjava/lang/String;Ljava/lang/String;)V

    throw p3
    :try_end_a
    .catch Lcom/freebuff/screenagent/AgentApiClient$ApiException; {:try_start_a .. :try_end_a} :catch_4
    .catch Ljava/net/SocketTimeoutException; {:try_start_a .. :try_end_a} :catch_3
    .catch Ljava/net/MalformedURLException; {:try_start_a .. :try_end_a} :catch_2
    .catch Ljava/io/IOException; {:try_start_a .. :try_end_a} :catch_1
    .catchall {:try_start_a .. :try_end_a} :catchall_4

    .line 119
    :catch_1
    move-exception p1

    goto :goto_7

    .line 117
    :catch_2
    move-exception p1

    goto :goto_8

    .line 115
    :catch_3
    move-exception p1

    goto :goto_9

    .line 113
    :catch_4
    move-exception p1

    goto :goto_a

    .line 122
    :catchall_3
    move-exception p1

    move-object p2, v2

    goto :goto_b

    .line 119
    :catch_5
    move-exception p1

    move-object p2, v2

    .line 120
    :goto_7
    :try_start_b
    new-instance p1, Lcom/freebuff/screenagent/AgentApiClient$ApiException;

    const-string p3, "NETWORK"

    const-string p4, "Cannot reach the server. Check the Server URL and that the server is running."

    invoke-direct {p1, v1, p3, p4}, Lcom/freebuff/screenagent/AgentApiClient$ApiException;-><init>(ILjava/lang/String;Ljava/lang/String;)V

    throw p1

    .line 117
    :catch_6
    move-exception p1

    move-object p2, v2

    .line 118
    :goto_8
    new-instance p1, Lcom/freebuff/screenagent/AgentApiClient$ApiException;

    const-string p3, "BAD_URL"

    const-string p4, "The Server URL is not valid. Open Screen Agent and fix it."

    invoke-direct {p1, v1, p3, p4}, Lcom/freebuff/screenagent/AgentApiClient$ApiException;-><init>(ILjava/lang/String;Ljava/lang/String;)V

    throw p1

    .line 115
    :catch_7
    move-exception p1

    move-object p2, v2

    .line 116
    :goto_9
    new-instance p1, Lcom/freebuff/screenagent/AgentApiClient$ApiException;

    const-string p3, "TIMEOUT"

    const-string p4, "The server took too long to answer. The task was stopped."

    invoke-direct {p1, v1, p3, p4}, Lcom/freebuff/screenagent/AgentApiClient$ApiException;-><init>(ILjava/lang/String;Ljava/lang/String;)V

    throw p1

    .line 113
    :catch_8
    move-exception p1

    move-object p2, v2

    .line 114
    :goto_a
    throw p1
    :try_end_b
    .catchall {:try_start_b .. :try_end_b} :catchall_4

    .line 122
    :catchall_4
    move-exception p1

    :goto_b
    iput-object v2, p0, Lcom/freebuff/screenagent/AgentApiClient;->active:Ljava/net/HttpURLConnection;

    .line 123
    if-eqz p2, :cond_a

    .line 125
    :try_start_c
    invoke-virtual {p2}, Ljava/net/HttpURLConnection;->disconnect()V
    :try_end_c
    .catchall {:try_start_c .. :try_end_c} :catchall_5

    .line 128
    goto :goto_c

    .line 126
    :catchall_5
    move-exception p2

    .line 130
    :cond_a
    :goto_c
    throw p1
.end method


# virtual methods
.method public cancel(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/json/JSONObject;
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/freebuff/screenagent/AgentApiClient$ApiException;
        }
    .end annotation

    .line 48
    new-instance v4, Lorg/json/JSONObject;

    invoke-direct {v4}, Lorg/json/JSONObject;-><init>()V

    .line 50
    :try_start_0
    const-string v0, "taskId"

    invoke-virtual {v4, v0, p3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    .line 53
    nop

    .line 54
    const-string p3, "/api/agent/cancel"

    invoke-static {p1, p3}, Lcom/freebuff/screenagent/AgentApiClient;->join(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const/16 v5, 0x1388

    const-string v1, "POST"

    move-object v0, p0

    move-object v3, p2

    invoke-direct/range {v0 .. v5}, Lcom/freebuff/screenagent/AgentApiClient;->request(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lorg/json/JSONObject;I)Lorg/json/JSONObject;

    move-result-object p1

    return-object p1

    .line 51
    :catch_0
    move-exception p1

    .line 52
    new-instance p1, Lcom/freebuff/screenagent/AgentApiClient$ApiException;

    const-string p2, "BAD_REQUEST"

    const-string p3, "Could not build the cancel request."

    const/4 v0, 0x0

    invoke-direct {p1, v0, p2, p3}, Lcom/freebuff/screenagent/AgentApiClient$ApiException;-><init>(ILjava/lang/String;Ljava/lang/String;)V

    throw p1
.end method

.method public cancelActive()V
    .locals 1

    .line 33
    iget-object v0, p0, Lcom/freebuff/screenagent/AgentApiClient;->active:Ljava/net/HttpURLConnection;

    .line 34
    if-eqz v0, :cond_0

    .line 36
    :try_start_0
    invoke-virtual {v0}, Ljava/net/HttpURLConnection;->disconnect()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 39
    goto :goto_0

    .line 37
    :catchall_0
    move-exception v0

    .line 41
    :cond_0
    :goto_0
    return-void
.end method

.method public health(Ljava/lang/String;Ljava/lang/String;)Lorg/json/JSONObject;
    .locals 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/freebuff/screenagent/AgentApiClient$ApiException;
        }
    .end annotation

    .line 58
    const-string v0, "/health"

    invoke-static {p1, v0}, Lcom/freebuff/screenagent/AgentApiClient;->join(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const/4 v5, 0x0

    const/16 v6, 0x1f40

    const-string v2, "GET"

    move-object v1, p0

    move-object v4, p2

    invoke-direct/range {v1 .. v6}, Lcom/freebuff/screenagent/AgentApiClient;->request(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lorg/json/JSONObject;I)Lorg/json/JSONObject;

    move-result-object p1

    return-object p1
.end method

.method public step(Ljava/lang/String;Ljava/lang/String;Lorg/json/JSONObject;)Lorg/json/JSONObject;
    .locals 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/freebuff/screenagent/AgentApiClient$ApiException;
        }
    .end annotation

    .line 44
    const-string v0, "/api/agent/step"

    invoke-static {p1, v0}, Lcom/freebuff/screenagent/AgentApiClient;->join(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const v6, 0x124f8

    const-string v2, "POST"

    move-object v1, p0

    move-object v4, p2

    move-object v5, p3

    invoke-direct/range {v1 .. v6}, Lcom/freebuff/screenagent/AgentApiClient;->request(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lorg/json/JSONObject;I)Lorg/json/JSONObject;

    move-result-object p1

    return-object p1
.end method
