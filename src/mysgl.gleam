import gleam/dynamic.{type Dynamic}
import gleam/list
import gleam/time/calendar
import gleam/time/timestamp

pub type Connection

pub type MysglError {
  MysglError
}

pub type Queried {
  Queried(count: Int, column_names: List(String), rows: List(Dynamic))
}

pub type Value {
  Integer(Int)
  Float(Float)
  Varchar(String)
  Binary(BitArray)
  Text(String)
  Date(calendar.Date)
  Time(calendar.TimeOfDay)
  Datetime(date: calendar.Date, time: calendar.TimeOfDay)
  Timestamp(timestamp.Timestamp)
  Null
}

fn value_to_dynamic(val: Value) -> Dynamic {
  case val {
    Integer(val) -> dynamic.int(val)
    Float(val) -> dynamic.float(val)
    Varchar(val) -> dynamic.string(val)
    Binary(val) -> dynamic.bit_array(val)
    Text(val) -> dynamic.string(val)
    Date(val) -> todo
    Time(val) -> todo
    Datetime(date:, time:) -> todo
    Timestamp(val) -> todo
    Null -> dynamic.nil()
  }
}

pub type Config {
  Config(
    host: String,
    port: Int,
    user: String,
    password: String,
    database: String,
  )
}

pub fn open(conf: Config) -> Result(Connection, MysglError) {
  open(conf)
}

@external(erlang, "mysgl_ffi", "open")
fn open_(opts: opts) -> Result(Connection, MysglError)

pub fn query(
  sql: String,
  params: List(Value),
  conn: Connection,
) -> Result(Queried, MysglError) {
  let params = list.map(params, value_to_dynamic)

  query_(conn, params, sql)
}

@external(erlang, "mysgl", "query")
fn query_(
  conn: Connection,
  params: List(Dynamic),
  sql: String,
) -> Result(Queried, MysglError)
