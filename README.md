# CommonJWT

## Base64URL encoding

`base64UrlEncode(value)` encodes a text value as unpadded Base64URL:

```RPGLE
dcl-s encoded varchar(524287);

encoded = base64UrlEncode('hello');
// encoded = "aGVsbG8"
```