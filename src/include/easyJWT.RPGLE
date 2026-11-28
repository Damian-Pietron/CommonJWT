dcl-pr base64UrlEncode varchar(524287);
  value varchar(524287) const;
end-pr;

dcl-proc base64UrlEncode export;
  dcl-pi *n varchar(524287);
    value varchar(524287) const;
  end-pi;

  dcl-s encoded varchar(524287);

  exec sql
    select replace(replace(qsys2.base64_encode(:value), '+', '-'), '/', '_')
      into :encoded
      from sysibm.sysdummy1;

  encoded = %trimr(encoded: '=');
  return encoded;
end-proc;